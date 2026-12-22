export const stepsKey = (at, steps) => {
  let h = 2166136261;
  for (const ch of JSON.stringify([at || "", steps])) h = Math.imul(h ^ ch.codePointAt(0), 16777619);
  return (h >>> 0).toString(36);
};
const ticksIn = (stored) => {
  try {
    const v = JSON.parse(stored || "{}");
    return v && typeof v == "object" && !Array.isArray(v) ? v : {};
  } catch {
    return {};
  }
};
export function ticksOf(stored, id, key, n) {
  const [bits, k] = String(ticksIn(stored)[id] || "").split("|");
  return Array.from({ length: n }, (_, i) => k === key && bits.length === n && bits[i] === "1");
}
export function withTick(stored, id, key, n, i, on, gone = () => !1) {
  const all = ticksIn(stored), t = ticksOf(stored, id, key, n);
  t[i] = !!on;
  for (const k of Object.keys(all)) k !== id && gone(k) && delete all[k];
  return t.some(Boolean) ? all[id] = `${t.map((x) => x ? 1 : 0).join("")}|${key}` : delete all[id], JSON.stringify(all);
}
export const tickCount = (ticks) => `${ticks.filter(Boolean).length} of ${ticks.length} ticked`, doneLabel = (ticks) => {
  const left = ticks.filter((x) => !x).length;
  return left ? `done, tell the Board (${left} step${left === 1 ? "" : "s"} left)` : "done, tell the Board";
}, stepsListHTML = ({ rec, steps, ticks, esc }) => `<div class="ostp" data-osrec="${esc(rec)}"><div class="osbar" aria-hidden="true"><i style="width:${Math.round(100 * ticks.filter(Boolean).length / ticks.length)}%"></i></div>${steps.map((s, i) => `<div class="osrow"><label><input type="checkbox" data-i="${i}" onchange="osTick(this)"${ticks[i] ? " checked" : ""}><span>${esc(s.text)}</span></label>${s.cmd ? `<div class="oscmd"><code>${esc(s.cmd)}</code><button type="button" class="btn sm" data-keep="1" data-t="${esc(s.cmd)}" onclick="copyText(this.dataset.t, this.nextElementSibling)" title="Copy the command">copy</button><span class="meta" aria-live="polite"></span></div>` : ""}</div>`).join("")}</div>`;
