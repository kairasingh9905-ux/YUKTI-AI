#!/usr/bin/env bash
# Run once, from the main folder of the project repo: bash setup.sh
set -e

[ -d .git ] || { echo "Run this from the main folder of your repo."; exit 1; }
[ -f client/src/features/auth/LoginPage.tsx ] && { echo "Setup was already done."; exit 1; }

printf "node_modules/\ndist/\n.env\n.env.*\n!.env.example\n" >> .gitignore

# ---------- frontend ----------
if [ ! -f client/package.json ]; then
  echo ">> If asked to install and start now, choose No."
  npm create vite@latest client -- --template react-ts
fi
cd client
npm install
npm install react-router @supabase/supabase-js qrcode.react lucide-react
npm install tailwindcss @tailwindcss/vite

cat > vite.config.ts <<'EOF'
import path from "path"
import tailwindcss from "@tailwindcss/vite"
import react from "@vitejs/plugin-react"
import { defineConfig } from "vite"

export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: { alias: { "@": path.resolve(import.meta.dirname, "./src") } },
})
EOF

echo '@import "tailwindcss";' > src/index.css

# "@/" import alias
for f in tsconfig.json tsconfig.app.json; do
  [ -f "$f" ] || continue
  grep -q '"@/\*"' "$f" && continue
  if grep -q '"compilerOptions"' "$f"; then
    sed -i.bak 's|"compilerOptions": *{|"compilerOptions": {\n    "paths": { "@/*": ["./src/*"] },|' "$f"
  else
    sed -i.bak '0,/{/s|{|{\n  "compilerOptions": { "paths": { "@/*": ["./src/*"] } },|' "$f"
  fi
  rm -f "$f.bak"
done

# placeholder pages
page() {
  mkdir -p "$(dirname "src/$1.tsx")"
  name=$(basename "$1")
  printf 'export default function %s() {\n  return <div>%s</div>\n}\n' "$name" "$name" > "src/$1.tsx"
}

for p in auth/LoginPage auth/SignupPage auth/ProtectedRoute \
  reporting/ReportingForm reporting/QrPass reporting/VerifyCheckIn \
  mess/MenuPage mess/MealRating mess/SkipMeal notifications/NotificationList \
  rooms/RoomList rooms/BookRoom rooms/RoommateQuiz \
  complaints/ComplaintForm complaints/ComplaintList \
  payments/FeePage payments/PaymentHistory payments/Receipt admin/WardenDashboard; do
  page "features/$p"
done
page components/layout/Navbar
page components/layout/Sidebar

cat > src/App.tsx <<'EOF'
import { BrowserRouter, Route, Routes } from "react-router"
import Navbar from "@/components/layout/Navbar"
import LoginPage from "@/features/auth/LoginPage"
import SignupPage from "@/features/auth/SignupPage"
import ReportingForm from "@/features/reporting/ReportingForm"
import VerifyCheckIn from "@/features/reporting/VerifyCheckIn"
import MenuPage from "@/features/mess/MenuPage"
import NotificationList from "@/features/notifications/NotificationList"
import RoomList from "@/features/rooms/RoomList"
import RoommateQuiz from "@/features/rooms/RoommateQuiz"
import ComplaintList from "@/features/complaints/ComplaintList"
import FeePage from "@/features/payments/FeePage"
import WardenDashboard from "@/features/admin/WardenDashboard"

export default function App() {
  return (
    <BrowserRouter>
      <Navbar />
      <Routes>
        <Route path="/" element={<LoginPage />} />
        <Route path="/signup" element={<SignupPage />} />
        <Route path="/reporting" element={<ReportingForm />} />
        <Route path="/verify" element={<VerifyCheckIn />} />
        <Route path="/mess" element={<MenuPage />} />
        <Route path="/notifications" element={<NotificationList />} />
        <Route path="/rooms" element={<RoomList />} />
        <Route path="/roommate" element={<RoommateQuiz />} />
        <Route path="/complaints" element={<ComplaintList />} />
        <Route path="/fees" element={<FeePage />} />
        <Route path="/warden" element={<WardenDashboard />} />
      </Routes>
    </BrowserRouter>
  )
}
EOF

mkdir -p src/lib src/types
cat > src/lib/supabase.ts <<'EOF'
import { createClient } from "@supabase/supabase-js"

export const supabase = createClient(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_ANON_KEY,
)
EOF
echo 'export const API_URL = import.meta.env.VITE_API_URL' > src/lib/api.ts
echo 'export type Role = "student" | "warden"' > src/types/index.ts
printf "VITE_SUPABASE_URL=\nVITE_SUPABASE_ANON_KEY=\nVITE_API_URL=http://localhost:5000\n" > .env.example

echo ">> shadcn setup: accept the default choices."
npx shadcn@latest init
npx shadcn@latest add button card input select dialog tabs badge avatar dropdown-menu sonner skeleton table
cd ..

# ---------- backend ----------
mkdir -p server/src/routes server/src/lib server/src/middleware
cd server
[ -f package.json ] || npm init -y
npm pkg set type=module scripts.dev="tsx watch src/index.ts"
npm install express cors dotenv razorpay @supabase/supabase-js
npm install -D typescript tsx @types/node @types/express @types/cors

for r in checkin rooms payments admin; do
  printf 'import { Router } from "express"\n\nconst router = Router()\n\nexport default router\n' > "src/routes/$r.ts"
done

cat > src/index.ts <<'EOF'
import "dotenv/config"
import cors from "cors"
import express from "express"
import admin from "./routes/admin.js"
import checkin from "./routes/checkin.js"
import payments from "./routes/payments.js"
import rooms from "./routes/rooms.js"

const app = express()
app.use(cors({ origin: process.env.CLIENT_URL }))
app.use(express.json())

app.use("/api/admin", admin)
app.use("/api/checkin", checkin)
app.use("/api/payments", payments)
app.use("/api/rooms", rooms)

app.listen(5000, () => console.log("Server running on port 5000"))
EOF
printf "SUPABASE_URL=\nSUPABASE_SERVICE_ROLE_KEY=\nCLIENT_URL=http://localhost:5173\nRAZORPAY_KEY_ID=\nRAZORPAY_KEY_SECRET=\n" > .env.example
cd ..

# ---------- database ----------
[ -f package.json ] || npm init -y
npm install -D supabase
[ -f supabase/config.toml ] || npx supabase init
mkdir -p supabase/migrations
touch supabase/migrations/.gitkeep

echo "Setup complete."
