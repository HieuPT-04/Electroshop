# ElectroShop

Full-stack commerce platform for electronics accessories. Customers can browse products, manage carts and wishlists, and place orders. Business accounts can request approval and place bulk orders. Admins manage the catalog, inventory, orders, vouchers, warranties, and reports.

## Stack

| App | Technology |
| --- | --- |
| Frontend | React, TypeScript, Vite, Tailwind CSS |
| Backend | Java 17, Spring Boot 4, Maven, JWT |
| Data | SQL Server, Redis |
| Optional integrations | SMTP, Google OAuth, Cloudflare R2, VNPay |

## Local setup

Requirements: Java 17, Node.js with npm, Docker Desktop. The following commands use PowerShell on Windows.

1. Copy `backend/.env.example` to `.env.local`. Set strong, unique `DB_PASSWORD` and `ADMIN_PASSWORD`. `.env.local` is ignored by Git. The sample R2 values only allow local startup; uploads need a real R2 account.
2. Start SQL Server, Redis, and Mailpit:

   ```powershell
   docker compose --env-file .env.local -f docker-compose.local.yml up -d
   ```

3. Create the database, then load the variables and start the backend. Spring Boot does not read `.env.local` automatically.

   ```powershell
   Get-Content .env.local | ForEach-Object { if ($_ -match '^([^#=]+)=(.*)$') { [Environment]::SetEnvironmentVariable($matches[1], $matches[2], 'Process') } }
   docker exec -e "SQLCMDPASSWORD=$env:DB_PASSWORD" electroshop-sqlserver-1 /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -Q "IF DB_ID('shop_system_electronics') IS NULL CREATE DATABASE shop_system_electronics"
   cd backend
   .\mvnw.cmd spring-boot:run
   ```

4. After the backend creates its tables, open another terminal in the repository root and run `./scripts/seed-demo.ps1`. This loads 27 demo products, 5 categories, 12 brands, branches, and stock. The seed script skips tables that already contain data.
5. Start the frontend in another terminal:

   ```powershell
   cd frontend
   npm ci
   npm run dev
   ```

Open <http://localhost:3000>. The API runs at <http://localhost:8080>; Mailpit's local mailbox is at <http://localhost:8025>. Set `VITE_API_URL` in `frontend/.env` if the API is elsewhere.

## Verification

- Backend: `cd backend; .\mvnw.cmd test` (requires the local services and environment variables above). The existing automated suite has two Spring context tests.
- Frontend: `cd frontend; npm run build; npx tsc --noEmit; npm audit`.
- Local API checks covered registration and OTP, login, token refresh, password reset, cart, wishlist, COD orders, business approval and bulk orders, admin dashboards, and report exports.
- `npm run lint` still reports 34 errors and 15 warnings in the inherited frontend code. There is no frontend automated test suite yet.

## Demo data and limits

The sample catalog contains accessories and electronics, not standalone phones. Product photos use public URLs on the original project's R2 bucket; all 27 returned HTTP 200 during local testing, but long-term availability is controlled by that bucket's owner. Real SMTP delivery, Google OAuth, R2 uploads, and VNPay payments require your own credentials and endpoint configuration. The frontend's largest initial JavaScript chunk is about 195 kB gzip after route-level code splitting.

## Credits

This repository combines code from `SBA301_BE` by bactxse180308 and `SBA-FE` by yakimo123. The UI uses shadcn/ui components (MIT) and Unsplash photos. Verify the original projects' licensing and replace external assets as needed before public or commercial use.
