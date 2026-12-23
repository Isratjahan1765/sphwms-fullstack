import React, { useState, useEffect } from 'react';
import { reportApi, warehouseApi } from '../api/endpoints';
import { useLang } from '../i18n/LanguageContext';


// ---------- helpers ----------
const fmt = (n) => Number(n || 0).toLocaleString('en-IN');               // 6,40,000
const lakh = (n) => `${(Number(n || 0) / 100000).toFixed(1)}L`;          // 6.4L

const CAT_COLORS = ['#5b9fe0', '#3db4d6', '#f0b27a', '#bbdaf5', '#8e7cc3'];
// pyramid colours, top layer -> bottom layer
const LAYER_COLORS = ['#f0b27a', '#3db4d6', '#1f5fa8', '#5b9fe0', '#bbdaf5'];

// round every percent, then fix the error on the largest slice so the sum is 100
function toPercents(list) {
  const total = list.reduce((s, c) => s + c.amount, 0);
  if (total <= 0) return list.map((c) => ({ ...c, value: 0 }));
  const out = list.map((c) => ({ ...c, value: Math.round((c.amount / total) * 100) }));
  const diff = 100 - out.reduce((s, c) => s + c.value, 0);
  if (diff !== 0) {
    let big = 0;
    out.forEach((c, i) => { if (c.amount > out[big].amount) big = i; });
    out[big].value += diff;
  }
  return out;
}

const titleCase = (s = '') => s.charAt(0).toUpperCase() + s.slice(1).toLowerCase();

// ---------- date helpers ----------
// Build yyyy-MM-dd from LOCAL date parts. toISOString() would shift the day back in UTC+6.
const pad = (n) => String(n).padStart(2, '0');
const isoDate = (d) => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`;
const monthStart = () => { const d = new Date(); return isoDate(new Date(d.getFullYear(), d.getMonth(), 1)); };
const monthEnd = () => { const d = new Date(); return isoDate(new Date(d.getFullYear(), d.getMonth() + 1, 0)); };

// only send the filters that have a value (the backend treats missing ones as "this month" / "all warehouses")
const buildParams = (from, to, warehouseId) => {
  const params = {};
  if (from) params.from = from;
  if (to) params.to = to;
  if (warehouseId) params.warehouseId = warehouseId;
  return params;
};

// ---------- pyramid (SVG) ----------
const P_W = 300;
const P_H = 300;
const GAP = 4;

function Pyramid({ layers }) {
  const { t } = useLang();
  // layers: top -> bottom
  const n = layers.length;
  const rowH = P_H / n;
  const half = (y) => (y / P_H) * (P_W / 2);

  return (
    <div className="pyr">
      <svg width={P_W} height={P_H} viewBox={`0 0 ${P_W} ${P_H}`} role="img" aria-label="Top products pyramid">
        {layers.map((l, i) => {
          const y0 = i * rowH + (i > 0 ? GAP / 2 : 0);
          const y1 = (i + 1) * rowH - (i < n - 1 ? GAP / 2 : 0);
          const cx = P_W / 2;
          const pts = [
            [cx - half(y0), y0],
            [cx + half(y0), y0],
            [cx + half(y1), y1],
            [cx - half(y1), y1],
          ].map((p) => p.join(',')).join(' ');
          return <polygon key={l.name} points={pts} fill={LAYER_COLORS[(LAYER_COLORS.length - n + i) % LAYER_COLORS.length]} />;
        })}
      </svg>

      <div className="pyr-labels" style={{ height: P_H }}>
        {layers.map((l) => (
          <div className="pyr-row" key={l.name} style={{ height: rowH }}>
            <span className="pyr-line" />
            <div>
              <div className="pyr-name">{l.name}</div>
              <div className="pyr-val">{t('Tk')} {fmt(l.value)}</div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}

// ---------- filter bar styles (inline so no CSS file needs to change) ----------
const filterBar = { display: 'flex', flexWrap: 'wrap', alignItems: 'flex-end', gap: 14, margin: '0 0 18px' };
const filterField = { display: 'flex', flexDirection: 'column', gap: 4, fontSize: 13, color: '#4a5878' };
const filterInput = {
  padding: '8px 10px', border: '1px solid #c9d3e3', borderRadius: 8, fontSize: 14,
  background: '#fff', color: '#14284b', minWidth: 150,
};
const filterReset = {
  padding: '9px 14px', border: '1px solid #c9d3e3', borderRadius: 8, background: '#fff',
  color: '#14284b', fontSize: 14, cursor: 'pointer',
};

// ---------- page ----------
export default function Reports() {
  const { t } = useLang();
  const [kpis, setKpis] = useState({ revenue: 0, expense: 0, netProfit: 0, donated: 0 });
  const [categories, setCategories] = useState([]);
  const [products, setProducts] = useState([]);
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(true);
  const [exporting, setExporting] = useState(false);
  const [toast, setToast] = useState('');

  // filters (default = this month, all warehouses, same as the backend default)
  const [from, setFrom] = useState(monthStart);
  const [to, setTo] = useState(monthEnd);
  const [warehouseId, setWarehouseId] = useState('');
  const [warehouses, setWarehouses] = useState([]);

  const rangeInvalid = Boolean(from && to && from > to);

  // warehouse dropdown options (once)
  useEffect(() => {
    warehouseApi.getAll()
      .then((d) => {
        const rows = Array.isArray(d) ? d : (d?.items || []);
        setWarehouses(rows.map((w) => ({ id: w.warehouseId ?? w.id, name: w.name })));
      })
      .catch(() => setWarehouses([]));
  }, []);

  // reload the report whenever a filter changes
  useEffect(() => {
    if (rangeInvalid) {
      setLoading(false);
      return undefined;
    }
    let cancelled = false;
    const params = buildParams(from, to, warehouseId);
    setLoading(true);
    setError('');

    Promise.all([
      reportApi.getSummary(params),
      reportApi.getRevenueByCategory(params),
      reportApi.getTopProducts(params),
    ])
      .then(([summary, cats, tops]) => {
        if (cancelled) return;
        const d = summary || {};
        setKpis({
          revenue: d.revenue ?? d.totalRevenue ?? 0,
          expense: d.expense ?? d.totalExpense ?? 0,
          netProfit: d.netProfit ?? 0,
          donated: d.donatedValue ?? 0,
        });

        const catRows = Array.isArray(cats) ? cats : (cats?.items || []);
        setCategories(toPercents(catRows.map((c) => ({
          name: titleCase(c.category),
          amount: Number(c.revenue),
        }))));

        // backend sends rank 1 first; pyramid shows rank 1 at the bottom, so reverse
        const topRows = (tops || []).map((p) => ({ name: p.productName, value: Number(p.revenue) }));
        setProducts(topRows.reverse());
      })
      .catch(() => { if (!cancelled) setError('Unable to load report data.'); })
      .finally(() => { if (!cancelled) setLoading(false); });

    return () => { cancelled = true; };
  }, [from, to, warehouseId, rangeInvalid]);

  const resetFilters = () => {
    setFrom(monthStart());
    setTo(monthEnd());
    setWarehouseId('');
  };

  const totalRevenue = categories.reduce((s, c) => s + c.amount, 0);
  const noData = !error && !loading && !rangeInvalid && totalRevenue === 0 && products.length === 0;

  // donut gradient
  let acc = 0;
  const stops = categories.map((c, i) => {
    const s = `${CAT_COLORS[i % CAT_COLORS.length]} ${acc}% ${acc + c.value}%`;
    acc += c.value;
    return s;
  }).join(', ');

  const onExport = async () => {
    setExporting(true);
    try {
      // the export uses exactly the same filters as the screen
      const res = await reportApi.exportXlsx(buildParams(from, to, warehouseId));   // must return a blob
      const blob = new Blob([res.data ?? res], {
        type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `report-${from || 'start'}_to_${to || 'end'}.xlsx`;
      a.click();
      URL.revokeObjectURL(url);
      setToast('Report exported successfully');
    } catch (err) {
      console.error('EXPORT ERROR:', err);
      setToast('Export failed - please try again.');
    } finally {
      setExporting(false);
      setTimeout(() => setToast(''), 3000);
    }
  };

  const cards = [
    { label: 'Total Revenue', value: kpis.revenue, cls: 'pill-1' },
    { label: 'Total Expense', value: kpis.expense, cls: 'pill-2' },
    { label: 'Net Profit', value: kpis.netProfit, cls: 'pill-3' },
    { label: 'Donated Value', value: kpis.donated, cls: 'pill-4' },
  ];

  return (
    <div className="rep">
      {/* Filters */}
      <div className="rep-filters" style={filterBar}>
        <label style={filterField}>
          {t('From')}
          <input
            type="date" style={filterInput} value={from} max={to || undefined}
            onChange={(e) => setFrom(e.target.value)}
          />
        </label>
        <label style={filterField}>
          {t('To')}
          <input
            type="date" style={filterInput} value={to} min={from || undefined}
            onChange={(e) => setTo(e.target.value)}
          />
        </label>
        <label style={filterField}>
          {t('Warehouse')}
          <select style={filterInput} value={warehouseId} onChange={(e) => setWarehouseId(e.target.value)}>
            <option value="">{t('All warehouses')}</option>
            {warehouses.map((w) => (
              <option key={w.id} value={w.id}>{w.name}</option>
            ))}
          </select>
        </label>
        <button type="button" style={filterReset} onClick={resetFilters}>{t('This month')}</button>
      </div>

      {rangeInvalid && <div className="rep-msg rep-err">{t('From date must not be after To date.')}</div>}
      {error && <div className="rep-msg rep-err">{t(error)}</div>}
      {noData && <div className="rep-msg">{t('No data available for the selected period.')}</div>}

      <div className="rep-cards">
        {cards.map((c) => (
          <div className="rep-card" key={c.label}>
            <span className={`rep-pill ${c.cls}`}>{t(c.label)}</span>
            <div className={`rep-num ${Number(c.value) < 0 ? 'neg' : ''}`}>
              {t('Tk')} {fmt(c.value)}
            </div>
          </div>
        ))}
      </div>

      <div className="rep-grid">
        {/* Revenue by Category */}
        <div className="rep-card rep-panel">
          <h3>{t('Revenue by Category')}</h3>
          {categories.length === 0 || totalRevenue === 0 ? (
            <p className="rep-empty">{t('No data')}</p>
          ) : (
            <div className="donut-wrap">
              <div className="donut" style={{ background: `conic-gradient(${stops})` }}>
                <div className="donut-hole">{t('Tk')} {lakh(totalRevenue)}</div>
              </div>
              <ul className="legend">
                {categories.map((c, i) => (
                  <li key={c.name}>
                    <i style={{ background: CAT_COLORS[i % CAT_COLORS.length] }} />
                    {c.name} <b>{c.value}%</b>
                  </li>
                ))}
              </ul>
            </div>
          )}
        </div>

        {/* Top 5 Products */}
        <div className="rep-card rep-panel">
          <h3>{t('Top 5 Products')}</h3>
          {products.length === 0 ? <p className="rep-empty">{t('No data')}</p> : <Pyramid layers={products} />}
        </div>
      </div>

      <button className="rep-export" onClick={onExport} disabled={exporting || rangeInvalid}>
        {exporting ? t('Exporting...') : t('Export XLSX')}
      </button>
      {toast && <div className="rep-toast">{t(toast)}</div>}
    </div>
  );
}
