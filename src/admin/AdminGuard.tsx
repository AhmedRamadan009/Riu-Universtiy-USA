// @ts-nocheck
// Recovered React component from the deployed site. Identifiers are from the production bundle.
export default function createAdminGuard(deps) {
  const { Fc, Mt, V } = deps;
  return function dde({ children: e }) { let { user: t, loading: n } = Fc(); return n ? (0, V.jsx)(`div`, { className: `flex items-center justify-center min-h-screen`, children: (0, V.jsx)(`div`, { className: `w-10 h-10 border-4 border-primary border-t-transparent rounded-full animate-spin` }) }) : t ? e : (0, V.jsx)(Mt, { to: `/login`, replace: !0 }); };
}