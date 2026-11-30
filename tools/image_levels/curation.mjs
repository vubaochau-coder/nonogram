// Tuyển chọn bộ màn: ưu tiên sự phong phú hơn số lượng.
//
// 1. Bỏ màn gần trùng: cùng kích thước và khác nhau dưới [nearDuplicate] số ô
//    (so cả bản lật ngang / dọc), hoặc trùng gốc tên (`titleStem`).
// 2. Chia màn theo nhóm chủ đề (`groupOf`), lấy lần lượt mỗi nhóm một màn
//    (vòng tròn) tới khi đủ [target] màn, mỗi nhóm tối đa [groupCap] màn.
// 3. Màn đối xứng (`isSymmetric`) chiếm tối đa [symmetricShare] bộ màn.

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

/** Nhóm chủ đề: hai từ đầu tên icon của bộ Nikoichu, các bộ khác theo tên bộ. */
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
 * Chọn bộ màn từ [items] (mỗi phần tử có `id`, `title`, `score`, `solution`,
 * `group`). Màn trong [keep] (id) luôn được giữ.
 */
export function curateLevels(items, { target = 500, groupCap = 25, symmetricShare = 0.2, nearDuplicate = 0.12, keep = [] } = {}) {
  const kept = new Set(keep);
  // Màn được giữ, rồi màn không đối xứng, được ưu tiên khi bỏ màn trùng.
  const priority = (it) => (kept.has(it.id) ? 0 : it.symmetric ? 2 : 1);
  const candidates = [...items].sort((a, b) => priority(a) - priority(b) || a.id.localeCompare(b.id));
  const unique = [];
  const titles = new Set();
  for (const it of candidates) {
    const title = titleStem(it.title);
    const duplicate = titles.has(title) || unique.some((u) => solutionDistance(u.solution, it.solution) < nearDuplicate);
    if (duplicate && !kept.has(it.id)) continue;
    titles.add(title);
    unique.push(it);
  }

  const groups = new Map();
  for (const it of unique) groups.set(it.group, [...(groups.get(it.group) ?? []), it]);
  // Trong mỗi nhóm: màn được giữ, rồi màn không đối xứng, rải đều độ khó.
  const queues = [...groups.keys()].sort().map((g) => {
    const members = groups.get(g);
    const order = (filter) => spreadOrder(members.filter(filter));
    return [...order((it) => kept.has(it.id)), ...order((it) => !kept.has(it.id) && !it.symmetric), ...order((it) => !kept.has(it.id) && it.symmetric)];
  });

  const maxSymmetric = Math.floor(target * symmetricShare);
  const chosen = [];
  let symmetric = 0;
  for (let round = 0; round < groupCap && chosen.length < target; round++) {
    for (const queue of queues) {
      const next = queue[round];
      if (!next || chosen.length >= target) continue;
      if (next.symmetric && symmetric >= maxSymmetric && !kept.has(next.id)) continue;
      if (next.symmetric) symmetric++;
      chosen.push(next);
    }
  }
  return chosen;
}
