import React, { createContext, useContext, useState, useEffect, useCallback } from 'react';
import { bn } from './translations';

const LanguageContext = createContext({ lang: 'en', setLang: () => {}, t: (s) => s });

const readLang = () => {
  try { return localStorage.getItem('sphwms_lang') === 'bn' ? 'bn' : 'en'; } catch { return 'en'; }
};

export function LanguageProvider({ children }) {
  const [lang, setLang] = useState(readLang);

  useEffect(() => {
    try { localStorage.setItem('sphwms_lang', lang); } catch {}
    document.documentElement.lang = lang;
  }, [lang]);

  const t = useCallback((s) => (lang === 'bn' && bn[s]) || s, [lang]);

  return (
    <LanguageContext.Provider value={{ lang, setLang, t }}>
      {children}
    </LanguageContext.Provider>
  );
}

export const useLang = () => useContext(LanguageContext);

export function LanguageToggle() {
  const { lang, setLang } = useLang();
  return (
    <button
      type="button"
      className="lang-btn"
      onClick={() => setLang(lang === 'en' ? 'bn' : 'en')}
    >
      {lang === 'en' ? 'বাংলা' : 'English'}
    </button>
  );
}
