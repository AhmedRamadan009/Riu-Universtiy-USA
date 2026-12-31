# RIU React recovery

This is an editable React project reconstructed from the JavaScript deployed at https://riu-university.org/ on 18 November 2026. The original source files were deleted. This is **not** the lost original source: the component names and local variable names inside the recovered code may be shortened, and the components use React's compiled `jsx`/`jsxs` calls instead of handwritten JSX markup.

## Where to edit

- `src/pages/`: public pages, including `src/pages/research/ResearchPage.tsx`.
- `src/pages/magazine/`: journal pages.
- `src/admin/`: dashboard pages and access guard.
- `src/layout/`: navigation, footer, layout, and startup screen.
- `src/App.tsx` and `src/AppRoutes.tsx`: application shell and routes.
- `src/runtime.js`: shared React libraries, authentication, data access, contexts, and component wiring recovered from the production bundle. This remains large and has minified identifiers; edits here require extra care.
- `src/site.css`: the deployed stylesheet.
- `public/`: images, static files, and Hostinger PHP upload endpoints.

## Develop and deploy

1. Install Node.js 20.19+ or 22.12+.
2. Run `npm ci` and `npm run dev`.
3. Edit the relevant component. Run `npm run build` to create `dist/` from **these React files**.
4. Upload the contents of `dist/` to Hostinger's `public_html/` after backing up the server files and database.

## Required Supabase migration

Before deploying this build, run `supabase/migrations/20261118_fix_public_applications_rls.sql` once in the Supabase SQL Editor. It adds two narrow RPC functions used by the public application and payment-receipt flow. Deploying the frontend without this migration will make the application form fail before payment.

The output bundle is newly compiled and will not have the same byte hash as the old deployed bundle. The public home, research page, login page, and unauthenticated admin redirect were tested in the browser. The admin dashboard after sign-in and every write operation still need acceptance testing. Do not describe this package as the exact original React source.

The `uploads/` media files and database are not included. Preserve the server's existing `uploads/` folder, and take a separate backup. The recovered `upload.php` accepts unauthenticated uploads, so review its security before public redeployment. Development uses the same live Supabase backend; avoid destructive testing on production data.
