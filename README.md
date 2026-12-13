<div align="center">
  <img src="frontend/public/logo.png" alt="ElectroShop Logo" width="84" />
  <h1>ElectroShop</h1>
  <p><strong>Full-stack e-commerce platform for electronics and accessories, supporting B2C retail, B2B bulk ordering, and complete store administration.</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Java-17-ED8B00?style=flat-square&logo=openjdk&logoColor=white" alt="Java 17" />
    <img src="https://img.shields.io/badge/Spring_Boot-4.0.1-6DB33F?style=flat-square&logo=springboot&logoColor=white" alt="Spring Boot" />
    <img src="https://img.shields.io/badge/React-18-61DAFB?style=flat-square&logo=react&logoColor=black" alt="React 18" />
    <img src="https://img.shields.io/badge/TypeScript-5-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript" />
    <img src="https://img.shields.io/badge/SQL_Server-2022-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white" alt="SQL Server" />
    <img src="https://img.shields.io/badge/Redis-7-DC382D?style=flat-square&logo=redis&logoColor=white" alt="Redis" />
  </p>

  <p>
    <a href="#overview">Overview</a> ·
    <a href="#features">Features</a> ·
    <a href="#tech-stack">Tech Stack</a> ·
    <a href="#getting-started">Getting Started</a>
  </p>
</div>

---

## Overview

**ElectroShop** is a full-stack commerce monorepo built for three user roles: **Customers (B2C)**, **Business Accounts (B2B)**, and **Administrators**. It covers the complete shopping lifecycle from catalog discovery, OTP authentication, and cart/checkout to B2B tiered bulk orders, warehouse inventory tracking, warranty lookup, and Excel reporting.

## Features

| Role | Highlights |
| :--- | :--- |
| **Customer (B2C)** | Browse & filter catalog, reviews, email OTP verification, Google OAuth2 login, cart, wishlist, vouchers, COD & **VNPay** checkout, order tracking, warranty lookup, and live chat. |
| **Business (B2B)** | Company registration & approval workflow, tiered bulk pricing (**Price Tiers**), bulk ordering, payment tracking, and order export. |
| **Admin** | Analytics dashboard, Excel reports, product/category/brand/media/voucher/supplier management, multi-branch warehouse stock (import/export/history), B2B approvals, warranties, and customer support chat. |

## Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend** | Java 17, Spring Boot 4.0.1, Spring Security, JWT, Google OAuth2, Spring Data JPA, Spring WebSocket, SpringDoc OpenAPI (Swagger), MapStruct, Actuator & Prometheus |
| **Frontend** | React 18, TypeScript, Vite 6, React Router DOM 7, Tailwind CSS 4, Radix UI, React Hook Form, Zod, Tiptap, Recharts, Framer Motion, Axios |
| **Data & Infra** | SQL Server 2022, Redis 7, Docker Compose, Mailpit (local SMTP) |
| **Integrations** | VNPay, Cloudflare R2 (S3-compatible), Apache POI (Excel export), Thymeleaf email templates |

## Project Structure

```text
Electroshop/
├── backend/                  # Spring Boot API & WebSocket server
├── frontend/                 # React + TypeScript SPA
├── scripts/seed-demo.ps1     # Optional demo data seed script
└── docker-compose.local.yml  # SQL Server, Redis & Mailpit
```

## Getting Started

**Prerequisites:** Java 17 · Node.js & npm · Docker Desktop (Windows PowerShell commands below)

### 1. Start local infrastructure

```powershell
Copy-Item .env.example .env.local
docker compose --env-file .env.local -f docker-compose.local.yml up -d
```

> Update `DB_PASSWORD` and `ADMIN_PASSWORD` in `.env.local` before running.

### 2. Create database & start backend

```powershell
Get-Content .env.local | ForEach-Object {
  if ($_ -match '^([^#=]+)=(.*)$') {
    [Environment]::SetEnvironmentVariable($matches[1], $matches[2], 'Process')
  }
}

docker exec -e "SQLCMDPASSWORD=$env:DB_PASSWORD" electroshop-sqlserver-1 `
  /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C `
  -Q "IF DB_ID('shop_system_electronics') IS NULL CREATE DATABASE shop_system_electronics"

cd backend
.\mvnw.cmd spring-boot:run
```

> Optional: after tables are created, run `./scripts/seed-demo.ps1` from the repo root to load demo products, brands, and stock.

### 3. Start frontend

```powershell
cd frontend
Copy-Item .env.example .env
npm ci
npm run dev
```

| Service | Local URL |
| :--- | :--- |
| **Frontend** | `http://localhost:3000` |
| **Backend API** | `http://localhost:8080` |
| **Swagger UI** | `http://localhost:8080/swagger-ui.html` |
| **Mailpit Inbox** | `http://localhost:8025` |

<details>
<summary><strong>Optional Integrations & Verification Commands</strong></summary>

Add `GOOGLE_CLIENT_*`, `R2_*`, `VNPAY_*`, or real `MAIL_*` credentials to `.env.local` when enabling those features.

```powershell
# Backend tests (requires local services running)
cd backend; .\mvnw.cmd test

# Frontend build & type check
cd frontend; npm run build; npx tsc --noEmit
```

</details>
