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
 * `group`, `symmetric`). Màn trong [keep] (id) luôn được giữ, màn trong
 * [drop] luôn bị bỏ (chọn tay, xem data/curation_overrides.json).
 *
 * Mỗi cụm màn trùng chỉ giữ một màn. Cụm được xếp vào hàng đợi của mọi nhóm
 * chủ đề có màn trong cụm; khi tới lượt, cụm giữ màn đầu tiên còn hợp lệ
 * (không đối xứng trước), nên màn đại diện bị loại thì màn khác thế chỗ.
 *
 * Trả về `{chosen, report}`: `report` ghi cho từng id lý do giữ / bỏ
 * (`kept`, `keep`, `drop`, `near`, `stem`, `sym`, `group`) và màn liên quan.
 */
export function curateLevels(items, { target = 500, groupCap = 25, symmetricShare = 0.2, nearDuplicate = 0.12, keep = [], drop = [] } = {}) {
  const forced = new Set(keep);
  const banned = new Set(drop);
  const report = new Map();
  for (const it of items) if (banned.has(it.id) && !forced.has(it.id)) report.set(it.id, { why: 'drop' });

  const priority = (it) => (it.symmetric ? 1 : 0);
  const pool = items
    .filter((it) => !report.has(it.id) && !forced.has(it.id))
    .sort((a, b) => priority(a) - priority(b) || a.id.localeCompare(b.id));
  const chosen = items.filter((it) => forced.has(it.id));
  for (const it of chosen) report.set(it.id, { why: 'keep' });
  // Màn giữ tay chiếm chỗ của cụm màn giống nó.
  const all = clusterLevels([...chosen, ...pool], nearDuplicate);
  const clusters = all.filter((c) => !c.members.some((m) => forced.has(m.id)));
  for (const c of all) {
    const pick = c.members.find((m) => forced.has(m.id));
    if (pick) for (const m of c.members) if (!report.has(m.id)) report.set(m.id, { why: m.duplicateKind ?? 'near', ref: pick.id });
  }

  const queues = new Map();
  for (const c of clusters) {
    for (const g of new Set(c.members.map((m) => m.group))) queues.set(g, [...(queues.get(g) ?? []), c]);
  }
  // Trong mỗi nhóm: cụm có màn không đối xứng trước, rải đều độ khó.
  const hasAsymmetric = (c) => c.members.some((m) => !m.symmetric);
  const ordered = [...queues.keys()].sort().map((g) => {
    const list = queues.get(g);
    return [...spreadOrder(list.filter(hasAsymmetric)), ...spreadOrder(list.filter((c) => !hasAsymmetric(c)))];
  });

  const maxSymmetric = Math.floor(target * symmetricShare);
  let symmetric = chosen.filter((it) => it.symmetric).length;
  const done = new Set();
  const cursor = ordered.map(() => 0);
  for (let round = 0; round < groupCap && chosen.length < target; round++) {
    ordered.forEach((queue, q) => {
      while (cursor[q] < queue.length && done.has(queue[cursor[q]])) cursor[q]++;
      const cluster = queue[cursor[q]];
      if (!cluster || chosen.length >= target) return;
      done.add(cluster);
      const pick = cluster.members.find((m) => !m.symmetric) ?? (symmetric < maxSymmetric ? cluster.members[0] : null);
      if (!pick) return;
      if (pick.symmetric) symmetric++;
      chosen.push(pick);
      report.set(pick.id, { why: 'kept' });
      for (const m of cluster.members) if (m !== pick) report.set(m.id, { why: m.duplicateKind ?? 'near', ref: pick.id });
    });
  }
  // Cụm không được chọn: màn đại diện bị loại vì hạn mức, các màn còn lại
  // ghi là trùng với nó.
  for (const c of clusters) {
    if (c.members.some((m) => report.get(m.id)?.why === 'kept')) continue;
    const [head, ...rest] = c.members;
    report.set(head.id, { why: done.has(c) ? 'sym' : 'group' });
    for (const m of rest) report.set(m.id, { why: m.duplicateKind ?? 'near', ref: head.id });
  }
  return { chosen, report };
}
