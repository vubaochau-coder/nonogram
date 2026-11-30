// Đo độ khó và xếp thứ tự màn chơi.
//
// Độ khó của một màn giải được bằng suy luận hàng/cột phụ thuộc vào:
// - kích thước: nhiều ô thì lâu hơn;
// - điểm bắt đầu: tỉ lệ ô suy ra được ngay từ lưới trống, chỉ nhìn từng
//   hàng/cột riêng lẻ (chồng khối). Ít điểm bắt đầu thì khó vào màn;
// - độ sâu: số vòng quét cả lưới cần để suy ra hết. Nhiều vòng nghĩa là phải
//   dùng kết quả hàng này để suy tiếp cột kia nhiều lần.

import { titleStem } from './curation.mjs';
import { deriveClues, solveLine } from './solver.mjs';

const clamp01 = (x) => Math.max(0, Math.min(1, x));

/** Các chỉ số độ khó của một lời giải (mảng hàng 0/1). */
export function difficultyMetrics(solution, pins = []) {
  const rows = solution.length;
  const cols = solution[0].length;
  const { rowClues, colClues } = deriveClues(solution);
  const blankRow = new Array(cols).fill(-1);
  const blankCol = new Array(rows).fill(-1);

  // Điểm bắt đầu: ô suy ra được từ lưới trống bằng một hàng hoặc một cột.
  const start = solution.map(() => new Array(cols).fill(false));
  const pinned = solution.map((row) => row.map(() => -1));
  for (const [r, c] of pins) ((pinned[r][c] = solution[r][c]), (start[r][c] = true));
  rowClues.forEach((clues, r) => solveLine(pins.length ? pinned[r] : blankRow, clues).forEach((v, c) => v !== -1 && (start[r][c] = true)));
  colClues.forEach((clues, c) =>
    solveLine(pins.length ? pinned.map((row) => row[c]) : blankCol, clues).forEach((v, r) => v !== -1 && (start[r][c] = true)),
  );
  const startRatio = start.flat().filter(Boolean).length / (rows * cols);

  // Độ sâu: số vòng quét (mỗi vòng giải lại mọi hàng rồi mọi cột) tới khi xong.
  const grid = pinned.map((row) => [...row]);
  let rounds = 0;
  for (let changed = true; changed; ) {
    changed = false;
    for (let r = 0; r < rows; r++) {
      const s = solveLine(grid[r], rowClues[r]);
      for (let c = 0; c < cols; c++) if (s[c] !== grid[r][c]) ((grid[r][c] = s[c]), (changed = true));
    }
    for (let c = 0; c < cols; c++) {
      const s = solveLine(grid.map((row) => row[c]), colClues[c]);
      for (let r = 0; r < rows; r++) if (s[r] !== grid[r][c]) ((grid[r][c] = s[r]), (changed = true));
    }
    if (changed) rounds++;
  }

  const cells = rows * cols;
  const score =
    0.45 * clamp01((cells - 40) / (530 - 40)) + 0.35 * clamp01(1 - startRatio) + 0.2 * clamp01((rounds - 1) / 6);
  return { cells, startRatio, rounds, score };
}

/** Chủ đề của màn (để không xếp hai màn cùng chủ đề gần nhau). */
const subjectOf = titleStem;

/**
 * Thứ tự "lý tưởng" theo răng cưa: chia màn (đã sắp dễ trước) thành các
 * chương [chapter] màn liên tiếp; trong mỗi chương chia ba dải diện tích bàn
 * (nhỏ / vừa / lớn) rồi lấy xen kẽ theo vòng, mỗi vòng một màn của từng dải,
 * bàn nhỏ trước. Độ khó tăng theo chương, còn trong chương thì cứ ba màn lại
 * quay về một bàn nhỏ để nghỉ, và kích thước bàn luôn thay đổi.
 */
export function sawtoothOrder(items, { chapter = 50, bands = 3 } = {}) {
  const sorted = [...items].sort((a, b) => a.score - b.score || a.cells - b.cells || a.id.localeCompare(b.id));
  const result = [];
  for (let start = 0; start < sorted.length; start += chapter) {
    const part = sorted.slice(start, start + chapter);
    const bySize = [...part].sort((a, b) => a.cells - b.cells || a.score - b.score);
    const groups = Array.from({ length: bands }, (_, b) =>
      bySize.slice(Math.round((b * part.length) / bands), Math.round(((b + 1) * part.length) / bands)).sort((x, y) => x.score - y.score),
    );
    const rounds = Math.max(...groups.map((g) => g.length));
    for (let r = 0; r < rounds; r++) for (const g of groups) if (r < g.length) result.push(g[r]);
  }
  return result;
}

/**
 * Xếp màn theo [sawtoothOrder], rồi giãn cách: tại mỗi vị trí chọn màn đầu
 * tiên trong [window] màn kế tiếp (chưa có thì tìm xa tới 4 × [window]) thoả
 * mọi điều kiện:
 * - không trùng chủ đề (tên) với [minGap] màn trước;
 * - không cùng nhóm (`group`) với [groupGap] màn trước;
 * - màn đối xứng (`symmetric`) không nằm trong [symmetricFrom] màn đầu và cách
 *   màn đối xứng trước ít nhất [symmetricGap] màn.
 * Không màn nào thoả thì nới dần: bỏ điều kiện đối xứng, rồi nhóm, rồi chủ đề.
 * Các màn trong [pinnedFirst] (id) được đặt lên đầu, trước mọi màn khác.
 */
export function orderLevels(
  items,
  { window = 6, minGap = 12, groupGap = 5, symmetricGap = 3, symmetricFrom = 20, pinnedFirst = [], chapter = 50 } = {},
) {
  const ordered = [];
  const rest = [...items];
  for (const id of pinnedFirst) {
    const index = rest.findIndex((it) => it.id === id);
    if (index === -1) throw new Error(`Màn mở đầu "${id}" không có trong danh sách`);
    ordered.push(rest.splice(index, 1)[0]);
  }
  const remaining = sawtoothOrder(rest, { chapter });
  const checks = [
    (it) => !it.symmetric || (ordered.length >= symmetricFrom && !ordered.slice(-symmetricGap).some((o) => o.symmetric)),
    (it) => !it.group || !ordered.slice(-groupGap).some((o) => o.group === it.group),
    (it) => !ordered.slice(-minGap).some((o) => subjectOf(o.title) === subjectOf(it.title)),
  ];
  while (remaining.length) {
    let index = -1;
    for (let relax = 0; relax <= checks.length && index === -1; relax++) {
      const fits = (it) => checks.slice(relax).every((check) => check(it));
      index = remaining.slice(0, window).findIndex(fits);
      if (index === -1) index = remaining.slice(0, 4 * window).findIndex(fits);
    }
    ordered.push(remaining.splice(Math.max(index, 0), 1)[0]);
  }
  return ordered;
}

/**
 * Nhãn độ khó 1–10 theo thứ hạng điểm trong cả bộ màn: mỗi mức chiếm khoảng
 * một phần mười số màn, nên nhãn trải đều thay vì dồn vào giữa.
 */
export function difficultyLabels(items) {
  const n = items.length;
  const rank = new Map([...items].sort((a, b) => a.score - b.score).map((it, i) => [it, i]));
  return items.map((it) => 1 + Math.min(9, Math.floor((10 * rank.get(it)) / n)));
}
