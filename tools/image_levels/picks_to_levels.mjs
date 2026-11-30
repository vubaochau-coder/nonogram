#!/usr/bin/env node
// Chuyển kết quả chọn trên trang picker (mỗi màn một file JSON, xuất từ cơ sở
// dữ liệu của trang) thành đầu vào cho tools/build_levels.dart.
//
// Cách dùng:
//   node tools/image_levels/picks_to_levels.mjs <picks.json | thư mục chứa picks/*.json> [--out=tools/image_levels/out] [--report=file.json]
//
// --report: ghi lý do giữ / bỏ của từng màn (để duyệt lại, không commit).
//
// Bản chụp kết quả duyệt đang dùng cho app: tools/image_levels/data/picks.json.
//
// Ghi ra levels.json và sources.json (nguồn + giấy phép). Bộ màn được tuyển
// chọn lại (xem curation.mjs: bỏ màn gần trùng, cân bằng chủ đề, hạn chế màn
// đối xứng); thứ tự và nhãn độ khó tính lại từ lời giải (xem ordering.mjs),
// không dùng điểm của trang chọn màn.
// Mỗi màn được kiểm tra lại: phải giải được hoàn toàn bằng suy luận.

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { curateLevels, groupOf, isSymmetric } from './curation.mjs';
import { difficultyLabels, difficultyMetrics, orderLevels } from './ordering.mjs';
import { analyze } from './solver.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const positional = process.argv.slice(2).filter((a) => !a.startsWith('--'));
const outArg = process.argv.find((a) => a.startsWith('--out='));
const outDir = outArg ? outArg.slice(6) : path.join(here, 'out');
if (positional.length !== 1) {
  console.error('Usage: node tools/image_levels/picks_to_levels.mjs <picks.json|picks-dir> [--out=dir]');
  process.exit(64);
}

const input = positional[0];
const docs = fs.statSync(input).isDirectory()
  ? fs
      .readdirSync(input, { recursive: true })
      .filter((f) => String(f).endsWith('.json'))
      .map((f) => JSON.parse(fs.readFileSync(path.join(input, String(f)), 'utf8')))
  : JSON.parse(fs.readFileSync(input, 'utf8'));
// Icon tự chấp nhận trong dữ liệu trang chọn màn (out/picker_icons.json, trường
// `auto`) được tính là đã chọn, trừ khi người duyệt đã lưu quyết định khác.
// Quyết định lưu trước `resetBefore` của icon (màn đã đưa về bản gốc) bị bỏ qua.
const pickerFile = path.join(here, 'out', 'picker_icons.json');
const pickerIcons = fs.existsSync(pickerFile) ? JSON.parse(fs.readFileSync(pickerFile, 'utf8')).icons : [];
const resetBefore = new Map(pickerIcons.filter((ic) => ic.resetBefore).map((ic) => [ic.key, ic.resetBefore]));
const decided = docs
  .map((doc) => doc.data ?? doc)
  .filter((p) => !resetBefore.has(p.key) || (p.updatedAt ?? '') >= resetBefore.get(p.key));
const decidedKeys = new Set(decided.map((p) => p.key));
const autoPicks = pickerIcons.length
  ? pickerIcons
      .filter((ic) => ic.auto && !decidedKeys.has(ic.key))
      .map((ic) => ({ key: ic.key, set: ic.set, icon: ic.icon, title: ic.title, author: ic.author, license: ic.license, status: 'picked', ...ic.auto, edits: [] }))
  : [];
const picks = [...decided, ...autoPicks].filter((p) => p.status === 'picked');

// Màn cần ghi công riêng ngoài bộ icon (hiện trong trang Giấy phép của app).
// Tux: Larry Ewing cho phép dùng/sửa hình với điều kiện ghi công anh và The GIMP.
const authorOverrides = {
  'nikoichu-1bit:Platforms_Linux_GNU_Penguin_Full': 'Tux (Larry Ewing, The GIMP)',
  'nikoichu-1bit:Platforms_Linux_GNU_Penguin_Head': 'Tux (Larry Ewing, The GIMP)',
};

const levels = [];
const problems = [];
for (const p of picks) {
  const grid = p.solution.map((row) => [...row].map(Number));
  // Ô ghim sẵn ([hàng, cột]) để màn chỉ còn một cách giải.
  const pins = p.pins ?? [];
  if (!analyze(grid, pins).lineSolvable) {
    problems.push(p.key);
    continue;
  }
  if (pins.length > Math.floor(0.05 * grid.length * grid[0].length)) {
    problems.push(`${p.key} (ghim quá 5% số ô)`);
    continue;
  }
  const id = p.key.replace(':', '-');
  const metrics = difficultyMetrics(grid, pins);
  levels.push({
    id,
    title: p.title,
    score: metrics.score,
    cells: metrics.cells,
    solution: grid,
    symmetric: isSymmetric(grid),
    group: groupOf({ set: p.set, icon: p.icon }),
    level: {
      source_puzzle_id: id,
      title: p.title,
      author: authorOverrides[p.key] ?? p.author,
      difficulty_score: Math.round(metrics.score * 100) / 100,
      rows: p.rows,
      cols: p.cols,
      solution: p.solution,
      ...(pins.length ? { pinned: pins } : {}),
    },
    source: { id, title: p.title, set: p.set, pinnedCells: pins.length, icon: p.icon, author: p.author, license: p.license, params: p.params, editedCells: p.edits?.length ?? 0, metrics },
  });
}
// Màn lấy nguyên từ các bộ nonogram có giấy phép mở (không phải chuyển từ
// icon), xem data/nonogram_db.json và docs/credits.md.
const authorFields = {
  'Jan Wolter': 'Jan Wolter (webpbn.com)',
  'Michael Terry': 'Michael Terry (nonogram-db)',
  'Frederico Vera': 'Frederico Vera (gnonograms)',
};
for (const p of JSON.parse(fs.readFileSync(path.join(here, 'data', 'nonogram_db.json'), 'utf8'))) {
  const grid = p.solution.map((row) => [...row].map(Number));
  if (!analyze(grid).lineSolvable) {
    problems.push(p.id);
    continue;
  }
  const author = authorFields[p.by];
  if (!author) throw new Error(`Chưa có ghi công cho tác giả "${p.by}" (${p.id})`);
  const metrics = difficultyMetrics(grid);
  levels.push({
    id: p.id,
    title: p.title,
    score: metrics.score,
    cells: metrics.cells,
    solution: grid,
    symmetric: isSymmetric(grid),
    group: groupOf({ set: 'nonogram-db' }),
    level: {
      source_puzzle_id: p.id,
      title: p.title,
      author,
      difficulty_score: Math.round(metrics.score * 100) / 100,
      rows: grid.length,
      cols: grid[0].length,
      solution: p.solution,
    },
    source: { id: p.id, title: p.title, set: 'nonogram-db', author: p.by, copyright: p.copyright, license: p.license, url: p.source, catalogue: p.catalogue, metrics },
  });
}
if (problems.length) console.warn(`Bỏ ${problems.length} màn không giải được bằng suy luận: ${problems.join(', ')}`);

// Màn mở đầu chọn tay (danh sách id), xem tools/image_levels/README.md.
const pinnedFile = path.join(here, 'data', 'pinned_first.json');
const pinnedFirst = fs.existsSync(pinnedFile) ? JSON.parse(fs.readFileSync(pinnedFile, 'utf8')) : [];
// Màn giữ / bỏ chọn tay (danh sách id), xem docs/level_format.md.
const overridesFile = path.join(here, 'data', 'curation_overrides.json');
const overrides = fs.existsSync(overridesFile) ? JSON.parse(fs.readFileSync(overridesFile, 'utf8')) : {};
const { chosen: curated, report } = curateLevels(levels, {
  keep: [...pinnedFirst, ...(overrides.keep ?? [])],
  drop: overrides.drop ?? [],
});
const reportArg = process.argv.find((a) => a.startsWith('--report='));
if (reportArg) fs.writeFileSync(reportArg.slice(9), JSON.stringify(Object.fromEntries(report), null, 1) + '\n');
const symmetricCount = curated.filter((it) => it.symmetric).length;
console.log(`Tuyển chọn: ${curated.length}/${levels.length} màn, ${symmetricCount} màn đối xứng`);
// Mỗi chương một phần mười bộ màn, trùng với một nhãn độ khó 1–10.
const ordered = orderLevels(curated, { pinnedFirst, chapter: Math.ceil(curated.length / 10) });
const labels = difficultyLabels(ordered);
const order = ordered.map((it, i) => {
  it.level.level = i + 1;
  it.level.difficulty = `${labels[i]}/10`;
  return [it.level, it.source];
});

fs.mkdirSync(outDir, { recursive: true });
fs.writeFileSync(path.join(outDir, 'levels.json'), JSON.stringify(order.map(([l]) => l), null, 1) + '\n');
fs.writeFileSync(path.join(outDir, 'sources.json'), JSON.stringify(order.map(([, s]) => s), null, 1) + '\n');
console.log(`${order.length} màn → ${outDir}`);
