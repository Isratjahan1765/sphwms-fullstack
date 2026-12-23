import React, { useState, useEffect } from 'react';
import { Search, Pencil, Ban, CircleCheck } from 'lucide-react';
import Modal from '../components/Modal';
import { warehouseApi } from '../api/endpoints';
import { useLang } from '../i18n/LanguageContext';

const COLORS = ['#5b9fe0', '#3db5d8', '#f4b27a', '#1f5fa8', '#9aa7ba', '#8fd19e'];

const fmtTk = (v) => `Tk ${Number(v || 0).toLocaleString('en-IN')}`;
const fmtLakh = (v) =>
  v >= 100000 ? `Tk ${(v / 100000).toFixed(1)}L` : fmtTk(v);
const shortName = (name) => String(name || '').replace(/^warehouse\s+/i, '');

const emptyForm = { name: '', location: '', inCharge: '', capacityKg: '' };

export default function Warehouses() {
  const { t } = useLang();
  const tkT = (s) => String(s).replace(/^Tk/, t('Tk'));
  const [warehouseList, setWarehouseList] = useState([]);
  const [showForm, setShowForm] = useState(false);
  const [editingId, setEditingId] = useState(null);
  const [showDetails, setShowDetails] = useState(null);
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('All');
  const [form, setForm] = useState(emptyForm);

  const loadWarehouses = () => {
    warehouseApi
      .getAll()
      .then((data) => {
        if (!data) return;
        setWarehouseList(
          data.map((w) => {
            const capacity = Number(w.capacityKg || 0);
            const used = Number(w.usedKg ?? w.totalStock ?? 0);
            return {
              id: w.warehouseId,
              code: w.code || '',
              name: w.name || '',
              location: w.location || '',
              incharge: w.inCharge ?? w.inchargeName ?? w.manager ?? '',
              capacity,
              used,
              usedPct: capacity ? Math.round((used / capacity) * 100) : 0,
              stockValue: Number(w.stockAmount ?? w.stockValue ?? w.totalValue ?? 0),
              status: w.status === 'ACTIVE' ? 'Active' : 'Inactive',
              stockBreakdown: w.stockBreakdown || [],
            };
          })
        );
      })
      .catch(() => {});
  };

  useEffect(() => {
    loadWarehouses();
  }, []);

  const statusCode = (w) => (w.status === 'Active' ? 'ACTIVE' : 'INACTIVE');

  // ---------- Add / Edit ----------
  const openAdd = () => {
    setEditingId(null);
    setForm(emptyForm);
    setShowForm(true);
  };
  const openEdit = (w) => {
    setEditingId(w.id);
    setForm({
      name: w.name,
      location: w.location,
      inCharge: w.incharge,
      capacityKg: String(w.capacity),
    });
    setShowForm(true);
  };

  const handleSave = async (e) => {
    e.preventDefault();
    const payload = {
      name: form.name,
      location: form.location,
      inCharge: form.inCharge,
      capacityKg: Number(form.capacityKg),
    };
    try {
      if (editingId) {
        const current = warehouseList.find((w) => w.id === editingId);
        await warehouseApi.update(editingId, { ...payload, status: statusCode(current) });
      } else {
        await warehouseApi.create(payload);
      }
      setShowForm(false);
      loadWarehouses();
    } catch (err) {
      alert(err.message || t('Failed to save warehouse'));
    }
  };

  // ---------- Activate / Deactivate ----------
  const toggleStatus = async (w) => {
    const next = w.status === 'Active' ? 'INACTIVE' : 'ACTIVE';
    if (next === 'INACTIVE') {
      const warn = w.used > 0 ? `\n\n${t('It still holds')} ${w.used.toLocaleString()} ${t('kg of stock.')}` : '';
      if (!window.confirm(`${t('Deactivate')} "${w.name}"?${warn}`)) return;
    }
    try {
      await warehouseApi.setStatus(w.id, next);
      loadWarehouses();
    } catch (err) {
      alert(err.message || t('Failed to change status'));
    }
  };

  // ---------- filter ----------
  const q = search.toLowerCase();
  const filtered = warehouseList.filter((w) => {
    const matchSearch =
      w.name.toLowerCase().includes(q) ||
      w.code.toLowerCase().includes(q) ||
      w.location.toLowerCase().includes(q);
    const matchStatus = statusFilter === 'All' || w.status === statusFilter;
    return matchSearch && matchStatus;
  });

  // ---------- Stock Value Share (pie) ----------
  const totalValue = filtered.reduce((s, w) => s + w.stockValue, 0);
  const useValue = totalValue > 0; // value na thakle kg diye dekhabe
  const shareOf = (w) => (useValue ? w.stockValue : w.used);
  const shareTotal = filtered.reduce((s, w) => s + shareOf(w), 0);
  const centerText = useValue ? tkT(fmtLakh(totalValue)) : `${shareTotal.toLocaleString()} ${t('kg')}`;

  const C = 2 * Math.PI * 50;
  let acc = 0;
  const slices = filtered.map((w, i) => {
    const frac = shareTotal ? shareOf(w) / shareTotal : 0;
    const slice = { w, frac, len: frac * C, offset: acc, color: COLORS[i % COLORS.length] };
    acc += slice.len;
    return slice;
  });

  return (
    <div>
      <div className="ar-head">
        <button className="btn btn-primary" onClick={openAdd}>+ {t('Add Warehouse')}</button>
      </div>

      {/* Search + status dropdown */}
      <div className="wh-toolbar">
        <div className="wh-searchbox">
          <Search size={20} />
          <input
            placeholder={t('Search name, code or location')}
            value={search}
            onChange={(e) => setSearch(e.target.value)}
          />
        </div>
        <select
          className="wh-select"
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
        >
          <option value="All">{t('All')}</option>
          <option value="Active">{t('Active')}</option>
          <option value="Inactive">{t('Inactive')}</option>
        </select>
      </div>

      {/* Warehouse cards */}
      <div className="wh-cards">
        {filtered.map((w) => (
          <div
            key={w.id}
            className={`wh-card ${w.status === 'Inactive' ? 'inactive' : ''}`}
            title={t('View details')}
            onClick={() => setShowDetails(w)}
          >
            <div className="wh-card-head">
              <h3 className="wh-card-title">
                {w.name} <small>{w.code}</small>
              </h3>
              <div className="wh-actions" onClick={(e) => e.stopPropagation()}>
                <button
                  className="wh-act wh-act-edit" title={t('Edit')}
                  aria-label={`Edit ${w.name}`} onClick={() => openEdit(w)}
                >
                  <Pencil size={18} />
                </button>
                {w.status === 'Active' ? (
                  <button
                    className="wh-act wh-act-off" title={t('Deactivate')}
                    aria-label={`Deactivate ${w.name}`} onClick={() => toggleStatus(w)}
                  >
                    <Ban size={18} />
                  </button>
                ) : (
                  <button
                    className="wh-act wh-act-on" title={t('Activate')}
                    aria-label={`Activate ${w.name}`} onClick={() => toggleStatus(w)}
                  >
                    <CircleCheck size={18} />
                  </button>
                )}
              </div>
            </div>
            <p>{w.location} · {t('In-charge')}: {w.incharge || '-'}</p>
            <p>{t('Capacity')}: {w.capacity.toLocaleString('en-IN')} {t('kg')}</p>
            <p>{t('Stock amount')}: <strong>{tkT(fmtTk(w.stockValue))}</strong></p>
            <div className="wh-progress">
              <div className="wh-progress-fill" style={{ width: `${Math.min(w.usedPct, 100)}%` }} />
            </div>
            <div className="wh-card-foot">
              <span className="wh-used">{w.usedPct}% {t('used')}</span>
              <span className={`wh-status ${w.status === 'Active' ? 'active' : 'inactive'}`}>
                {t(w.status)}
              </span>
            </div>
          </div>
        ))}
        {filtered.length === 0 && <p style={{ opacity: 0.6 }}>{t('No warehouses found')}</p>}
      </div>

      {/* Charts */}
      {filtered.length > 0 && (
        <div className="wh-charts">
          <div className="pg-card">
            <h3 className="pg-card-title">{t('Capacity Used')}</h3>
            <div className="wh-bars">
              {filtered.map((w, i) => (
                <div className="wh-bar-col" key={w.id}>
                  <div
                    className="wh-bar"
                    title={`${w.name}: ${w.usedPct}%`}
                    style={{
                      height: `${Math.min(w.usedPct, 100) * 2.6}px`,
                      background: COLORS[i % COLORS.length],
                    }}
                  />
                  <div className="wh-bar-dot" />
                  <div className="wh-bar-label">{shortName(w.name)}</div>
                </div>
              ))}
            </div>
          </div>

          <div className="pg-card">
            <h3 className="pg-card-title">{t('Stock Value Share')}</h3>
            <div className="wh-donut-wrap">
              <svg className="wh-donut" viewBox="0 0 200 200">
                {slices.map((s) => (
                  <circle
                    key={s.w.id}
                    cx="100" cy="100" r="50" fill="none"
                    stroke={s.color} strokeWidth="100"
                    strokeDasharray={`${s.len} ${C - s.len}`}
                    strokeDashoffset={-s.offset}
                    transform="rotate(-90 100 100)"
                  />
                ))}
                <circle cx="100" cy="100" r="44" fill="#0f2a4d" />
                <text x="100" y="106" textAnchor="middle" fontSize="16"
                  fontWeight="700" fill="#fff">
                  {centerText}
                </text>
              </svg>
              <ul className="wh-legend">
                {slices.map((s) => (
                  <li key={s.w.id}>
                    <span className="wh-dot" style={{ background: s.color }} />
                    <span>
                      {s.w.name} <strong>{Math.round(s.frac * 100)}%</strong>
                    </span>
                  </li>
                ))}
              </ul>
            </div>
          </div>
        </div>
      )}

      {/* Add / Edit Modal */}
      {showForm && (
        <Modal
          title={editingId ? t('Edit Warehouse') : t('Add New Warehouse')}
          onClose={() => setShowForm(false)}
        >
          <form onSubmit={handleSave}>
            <div className="form-group">
              <label>{t('Warehouse Name')}</label>
              <input required value={form.name}
                onChange={(e) => setForm({ ...form, name: e.target.value })}
                placeholder={t('e.g. Central Warehouse')} />
            </div>
            <div className="form-group">
              <label>{t('Location')}</label>
              <input required value={form.location}
                onChange={(e) => setForm({ ...form, location: e.target.value })}
                placeholder={t('e.g. Gazipur')} />
            </div>
            <div className="form-group">
              <label>{t('In-charge')}</label>
              <input value={form.inCharge}
                onChange={(e) => setForm({ ...form, inCharge: e.target.value })}
                placeholder={t('e.g. Abdul Karim')} />
            </div>
            <div className="form-group">
              <label>{t('Capacity (kg)')}</label>
              <input required type="number" min="1" value={form.capacityKg}
                onChange={(e) => setForm({ ...form, capacityKg: e.target.value })}
                placeholder={t('e.g. 10000')} />
            </div>
            <div style={{ display: 'flex', justifyContent: 'flex-end', gap: 10, marginTop: 20 }}>
              <button type="button" className="btn btn-secondary" onClick={() => setShowForm(false)}>{t('Cancel')}</button>
              <button type="submit" className="btn btn-primary">{t('Save')}</button>
            </div>
          </form>
        </Modal>
      )}

      {/* Details Modal */}
      {showDetails && (
        <Modal title={`${showDetails.name} (${showDetails.code})`} onClose={() => setShowDetails(null)}>
          <div style={{ marginBottom: 15 }}>
            <p><strong>{t('Location')}:</strong> {showDetails.location}</p>
            <p><strong>{t('In-charge')}:</strong> {showDetails.incharge || '-'}</p>
            <p><strong>{t('Capacity')}:</strong> {showDetails.capacity.toLocaleString()} {t('kg')}</p>
            <p><strong>{t('Used Stock')}:</strong> {showDetails.used.toLocaleString()} {t('kg')} ({showDetails.usedPct}%)</p>
            <p><strong>{t('Status')}:</strong> {t(showDetails.status)}</p>
          </div>
          <h4>{t('Stock Breakdown by Product')}</h4>
          <table className="pg-table" style={{ marginTop: 10 }}>
            <thead>
              <tr><th>{t('Product')}</th><th>{t('Quantity (kg)')}</th></tr>
            </thead>
            <tbody>
              {showDetails.stockBreakdown.length > 0 ? (
                showDetails.stockBreakdown.map((sb, idx) => (
                  <tr key={idx}>
                    <td>{sb.productName || sb.product}</td>
                    <td>{Number(sb.quantity || sb.qty).toLocaleString()}</td>
                  </tr>
                ))
              ) : (
                <tr><td colSpan="2" style={{ textAlign: 'center', color: '#888' }}>{t('No active stock records')}</td></tr>
              )}
            </tbody>
          </table>
        </Modal>
      )}
    </div>
  );
}