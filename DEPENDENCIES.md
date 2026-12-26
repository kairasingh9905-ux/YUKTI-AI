# Dependencies

This inventory covers every direct dependency declared in the root, client, and server `package.json` files. The package lockfiles contain the exact resolved versions and the full transitive dependency trees.

## Root

| Package | Declared version | Type | Purpose |
| --- | --- | --- | --- |
| `supabase` | `^3.8.0` | Development | Supabase CLI for managing the project's local Supabase configuration and migrations. |

## Client

### Runtime dependencies

| Package | Declared version | Purpose |
| --- | --- | --- |
| `@base-ui/react` | `^1.10.0` | Accessible React primitives used by the UI components. |
| `@fontsource-variable/geist` | `^6.0.0` | Geist Variable font files imported by global CSS. |
| `@supabase/supabase-js` | `^2.121.0` | Supabase client SDK; used by `src/lib/supabase.ts`. |
| `class-variance-authority` | `^0.7.1` | Builds variant-based component class names. |
| `cn` | `^0.5.2` | Class-name helper used by UI components. |
| `lucide-react` | `^1.96.0` | Icons used by UI components. |
| `next` | `^16.1.1` | Next.js framework and App Router. |
| `next-themes` | `^0.4.6` | Theme support used by the Sonner wrapper component. |
| `qrcode.react` | `^4.2.0` | QR-code rendering; reserved for the QR-pass feature and not imported yet. |
| `react` | `^19.3.1` | React UI runtime. |
| `react-dom` | `^19.3.1` | React DOM renderer used by Next.js. |
| `sonner` | `^2.0.8` | Toast component wrapped by `src/components/ui/sonner.tsx`. |
| `tailwindcss` | `^4.3.5` | Utility-first CSS framework. |
| `tw-animate-css` | `^1.5.0` | Animation utilities imported by global CSS. |

### Development dependencies

| Package | Declared version | Purpose |
| --- | --- | --- |
| `@tailwindcss/postcss` | `^4.3.5` | Tailwind CSS PostCSS integration for Next.js. |
| `@types/node` | `^26.6.12` | Node.js type definitions for the Next.js config and tooling. |
| `@types/react` | `^19.3.4` | React type definitions. |
| `@types/react-dom` | `^19.3.0` | React DOM type definitions. |
| `oxlint` | `^1.98.0` | JavaScript and TypeScript linter. |
| `shadcn` | `^4.24.1` | shadcn component/configuration CLI; kept as a development-only tool. |
| `typescript` | `~7.1.2` | TypeScript compiler and type checker. |

## Server

### Runtime dependencies

| Package | Declared version | Purpose |
| --- | --- | --- |
| `@supabase/supabase-js` | `^2.121.0` | Supabase SDK for server-side database and service operations; not imported by the current placeholder routes yet. |
| `cors` | `^2.8.6` | Configures cross-origin requests for the Express API. |
| `dotenv` | `^18.0.10` | Loads server environment variables from `.env` files. |
| `express` | `^5.3.0` | HTTP server and API routing. |
| `razorpay` | `^2.9.9` | Payment gateway SDK; not imported by the current placeholder routes yet. |

### Development dependencies

| Package | Declared version | Purpose |
| --- | --- | --- |
| `@types/cors` | `^2.8.19` | Type definitions for `cors`. |
| `@types/express` | `^5.0.6` | Type definitions for Express. |
| `@types/node` | `^26.6.12` | Node.js type definitions. |
| `tsx` | `^4.23.16` | Runs the TypeScript server during development. |
| `typescript` | `^7.1.2` | TypeScript compiler and type checker. |

## Redundancy notes

- There are no duplicate direct dependencies within an individual package. The Supabase SDK and TypeScript appear in both client and server manifests because those are separately installed packages.
- `shadcn` is a CLI, not an application runtime library, so it is declared under client `devDependencies`.
- `qrcode.react`, server `@supabase/supabase-js`, and `razorpay` are not used by current source code. They appear to be reserved for the QR, database, and payment features; remove them if those features are no longer in scope.
- The Sonner wrapper references `sonner` and `next-themes`, but the wrapper is not currently mounted in the app layout.
- `setup.sh` still contains the old Vite scaffolding and dependency installation steps. It should not be used to configure this Next.js client.
