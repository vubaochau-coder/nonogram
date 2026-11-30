// Tuyển chọn bộ màn: không lặp lại hình giống nhau, không spam màn đối xứng.
//
// 1. Gom màn gần trùng thành cụm: cùng kích thước và khác nhau dưới
//    [nearDuplicate] số ô (so cả bản lật ngang / dọc), hoặc trùng gốc tên
//    (`titleStem`). Mỗi cụm giữ một màn.
// 2. Màn đối xứng (`isSymmetric`) chiếm tối đa [symmetricShare] bộ màn.

// Từ chỉ biến thể ở cuối tên ("Stairs Up" / "Stairs Down", "Key 2"…).
const variantWords = new Set(['up', 'down', 'left', 'right', 'empty', 'full', 'open', 'closed', 'negative', 'on', 'off', 'big', 'small', 'alt']);

/** Gốc tên của màn: chữ thường, bỏ các từ chỉ biến thể và số ở cuối. */
export function titleStem(title) {
  const words = title.trim().toLowerCase().split(/\s+/);
  while (words.length > 1 && (variantWords.has(words.at(-1)) || /^\d+$/.test(words.at(-1)))) words.pop();
  return words.join(' ');
}

/** Tỉ lệ ô trùng với ô đối xứng qua trục dọc (trái–phải) và trục ngang. */
export function symmetryRatio(solution) {
  const rows = solution.length;
  const cols = solution[0].length;
  let lr = 0;
  let tb = 0;
  for (let r = 0; r < rows; r++) {
    for (let c = 0; c < cols; c++) {
      if (solution[r][c] === solution[r][cols - 1 - c]) lr++;
      if (solution[r][c] === solution[rows - 1 - r][c]) tb++;
    }
  }
  return Math.max(lr, tb) / (rows * cols);
}

/** Màn đối xứng: ít nhất 95% số ô trùng với ô đối xứng qua một trục. */
export const isSymmetric = (solution) => symmetryRatio(solution) >= 0.95;

/** Nhóm chủ đề (chỉ dùng để giãn cách khi xếp thứ tự): hai từ đầu tên icon của bộ Nikoichu, các bộ khác theo tên bộ. */
export function groupOf(source) {
  if (source.set !== 'nikoichu-1bit') return source.set;
  return source.icon.split('_').slice(0, 2).join('_');
}

/** Tỉ lệ ô khác nhau nhỏ nhất giữa hai lời giải, tính cả bản lật; 1 nếu khác kích thước. */
export function solutionDistance(a, b) {
  if (a.length !== b.length || a[0].length !== b[0].length) return 1;
  const rows = a.length;
  const cols = a[0].length;
  const flips = [
    (r, c) => [r, c],
    (r, c) => [r, cols - 1 - c],
    (r, c) => [rows - 1 - r, c],
    (r, c) => [rows - 1 - r, cols - 1 - c],
  ];
  let best = rows * cols;
  for (const flip of flips) {
    let diff = 0;
    for (let r = 0; r < rows && diff < best; r++) {
      for (let c = 0; c < cols; c++) {
        const [fr, fc] = flip(r, c);
        if (a[r][c] !== b[fr][fc]) diff++;
      }
    }
    best = Math.min(best, diff);
  }
  return best / (rows * cols);
}

/** Thứ tự lấy màn trong một nhóm: rải đều theo độ khó (0, 1/2, 1/4, 3/4…). */
function spreadOrder(items) {
  const sorted = [...items].sort((a, b) => a.score - b.score || a.id.localeCompare(b.id));
  const key = (i) => {
    // Đảo bit thứ hạng (van der Corput) để lấy xen dễ / khó.
    let x = 0;
    for (let bit = 0.5, n = i + 1; n > 0; bit /= 2, n >>= 1) if (n & 1) x += bit;
    return x;
  };
  return sorted.map((it, i) => [key(i), it]).sort((a, b) => a[0] - b[0]).map(([, it]) => it);
}

/**
 * Gom màn thành cụm: màn trùng gốc tên hoặc gần trùng hình với màn đại diện
 * của một cụm thì vào cụm đó. Màn đại diện là màn đầu tiên theo thứ tự ưu
 * tiên (màn giữ tay, rồi màn không đối xứng).
 */
function clusterLevels(candidates, nearDuplicate) {
  const clusters = [];
  const byStem = new Map();
  for (const it of candidates) {
    const stem = titleStem(it.title);
    const sameStem = byStem.get(stem);
    const near = sameStem ? null : clusters.find((c) => solutionDistance(c.members[0].solution, it.solution) < nearDuplicate);
    const cluster = sameStem ?? near;
    if (cluster) {
      cluster.members.push(it);
      it.duplicateKind = sameStem ? 'stem' : 'near';
      continue;
    }
    const created = { members: [it], id: it.id, score: it.score };
    byStem.set(stem, created);
    clusters.push(created);
  }
  return clusters;
}

/**
 * Chọn bộ màn từ [items] (mỗi phần tử có `id`, `title`, `score`, `solution`,
 * `symmetric`). Màn trong [keep] (id) luôn được giữ, màn trong [drop] luôn
 * bị bỏ (chọn tay, xem data/curation_overrides.json).
 *
 * Mỗi cụm màn trùng giữ đúng một màn: màn không đối xứng đầu tiên của cụm
 * nếu có. Cụm toàn màn đối xứng chỉ được giữ trong hạn mức
 * [symmetricShare] của cả bộ, rải đều độ khó.
 *
 * Trả về `{chosen, report}`: `report` ghi cho từng id lý do giữ / bỏ
 * (`kept`, `keep`, `drop`, `near`, `stem`, `sym`) và màn liên quan (`ref`).
 */
export function curateLevels(items, { symmetricShare = 0.2, nearDuplicate = 0.12, keep = [], drop = [] } = {}) {
  const forced = new Set(keep);
  const report = new Map();
  for (const it of items) if (drop.includes(it.id) && !forced.has(it.id)) report.set(it.id, { why: 'drop' });

  const chosen = items.filter((it) => forced.has(it.id));
  for (const it of chosen) report.set(it.id, { why: 'keep' });
  const pool = items
    .filter((it) => !report.has(it.id))
    .sort((a, b) => Number(a.symmetric) - Number(b.symmetric) || a.id.localeCompare(b.id));
  const clusters = clusterLevels([...chosen, ...pool], nearDuplicate);

  const take = (cluster, pick) => {
    if (!forced.has(pick.id)) {
      chosen.push(pick);
      report.set(pick.id, { why: 'kept' });
    }
    for (const m of cluster.members) if (!report.has(m.id)) report.set(m.id, { why: m.duplicateKind ?? 'near', ref: pick.id });
  };
  // Cụm có màn giữ tay: màn đó đại diện cho cả cụm.
  const open = [];
  for (const c of clusters) {
    const pinned = c.members.find((m) => forced.has(m.id));
    if (pinned) take(c, pinned);
    else open.push(c);
  }
  for (const c of open) {
    const pick = c.members.find((m) => !m.symmetric);
    if (pick) take(c, pick);
  }
  // Màn đối xứng: tối đa [symmetricShare] cả bộ (s / (n + s) ≤ share).
  const symmetricOnly = spreadOrder(open.filter((c) => c.members.every((m) => m.symmetric)));
  const asymmetric = chosen.filter((it) => !it.symmetric).length;
  let room = Math.floor((asymmetric * symmetricShare) / (1 - symmetricShare)) - chosen.filter((it) => it.symmetric).length;
  for (const c of symmetricOnly) {
    if (room-- > 0) {
      take(c, c.members[0]);
      continue;
    }
    const [head, ...rest] = c.members;
    report.set(head.id, { why: 'sym' });
    for (const m of rest) report.set(m.id, { why: m.duplicateKind ?? 'near', ref: head.id });
  }
  return { chosen, report };
}
