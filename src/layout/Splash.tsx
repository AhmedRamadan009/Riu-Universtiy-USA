// @ts-nocheck
// Recovered React component from the deployed site. Identifiers are from the production bundle.
export default function createSplash(deps) {
  const { Fl, V, w } = deps;
  return function pde() {
    let [e, t] = (0, w.useState)(!0), [n, r] = (0, w.useState)(!1);
    return (0, w.useEffect)(() => { let e = setTimeout(() => { r(!0), setTimeout(() => t(!1), 600); }, 1800); return () => clearTimeout(e); }, []), e ? (0, V.jsxs)(`div`, { className: `fixed inset-0 z-[9999] flex flex-col items-center justify-center bg-gradient-to-br from-[#0a2d36] via-[#0f4655] to-[#155f72] transition-opacity duration-600 ${n ? `opacity-0` : `opacity-100`}`, style: { transition: `opacity 0.6s ease` }, children: [(0, V.jsx)(`div`, { className: `absolute inset-0 opacity-10`, style: { backgroundImage: `radial-gradient(circle at 1px 1px, white 1px, transparent 0)`, backgroundSize: `28px 28px` } }), (0, V.jsx)(`div`, { className: `absolute w-72 h-72 rounded-full border border-primary/20 animate-ping`, style: { animationDuration: `2.5s` } }), (0, V.jsx)(`div`, { className: `absolute w-52 h-52 rounded-full border border-primary/30 animate-ping`, style: { animationDuration: `2s`, animationDelay: `0.3s` } }), (0, V.jsxs)(`div`, { className: `relative z-10 flex flex-col items-center gap-6`, children: [(0, V.jsxs)(`div`, { className: `relative`, children: [(0, V.jsx)(`div`, { className: `w-24 h-24 rounded-full border-4 border-primary/30 border-t-primary animate-spin`, style: { animationDuration: `1s` } }), (0, V.jsx)(`div`, { className: `absolute inset-2 rounded-full bg-primary flex items-center justify-center shadow-lg`, children: (0, V.jsx)(Fl, { className: `w-9 h-9 text-white` }) })] }), (0, V.jsxs)(`div`, { className: `text-center space-y-1`, children: [(0, V.jsx)(`h1`, { className: `text-white font-bold text-2xl tracking-wide`, style: { fontFamily: `system-ui, sans-serif` }, children: `جامعة ربانيين العالمية` }), (0, V.jsx)(`p`, { className: `text-white/60 text-sm tracking-widest uppercase`, children: `Rabbanien International University` })] }), (0, V.jsx)(`div`, { className: `w-48 h-1 rounded-full bg-white/10 overflow-hidden mt-2`, children: (0, V.jsx)(`div`, { className: `h-full bg-primary rounded-full`, style: { animation: `loadProgress 1.6s ease-in-out forwards` } }) })] }), (0, V.jsx)(`style`, { children: `
        @keyframes loadProgress {
          from { width: 0%; }
          to { width: 100%; }
        }
      ` })] }) : null;
};
}