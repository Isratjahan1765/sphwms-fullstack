import React, { useState, useEffect } from 'react';
import { authApi } from '../api/endpoints';

const ROLE_LABELS = {
  MANAGER: 'Warehouse Manager',
  DRIVER: 'Driver',
};

const getInitials = (name) =>
  (name || '?')
    .split(' ')
    .filter(Boolean)
    .slice(0, 2)
    .map((part) => part[0].toUpperCase())
    .join('');

export default function Profile() {
  const [user, setUser] = useState(null);
  const [error, setError] = useState('');

  useEffect(() => {
    authApi.me()
      .then((data) => setUser(data))
      .catch((err) => setError(err?.message || 'Could not load profile.'));
  }, []);

  if (error) return <div className="card" style={{ padding: 24 }}>{error}</div>;
  if (!user) return <div className="card" style={{ padding: 24 }}>Loading...</div>;

  const name = user.fullName || user.name;
  const role = ROLE_LABELS[user.role] || user.role;

  const fields = [
    ['👤 Name', name],
    ['🏷️ Role', role],
    ['🆔 Username', user.username],
    ['📞 Phone', user.phone],
    ['📧 Email', user.email],
  ];

  return (
    <div className="profile-card card">
      <div className="profile-header">
        <div className="profile-avatar">{getInitials(name)}</div>
        <div>
          <h2 style={{ fontSize: 22, fontWeight: 700 }}>{name}</h2>
          <span className="badge badge-info" style={{ marginTop: 6 }}>{role}</span>
        </div>
      </div>

      {fields.map(([label, value]) => (
        <div className="profile-field" key={label}>
          <span className="field-label">{label}</span>
          <span className="field-value">{value || '-'}</span>
        </div>
      ))}
    </div>
  );
}
