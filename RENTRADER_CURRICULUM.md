# 🏠 Rentrader — Full-Stack Zillow Rental Clone

## Curriculum & Progress Tracker

**Tech Stack:** .NET 8 Web API | React + TypeScript | PostgreSQL | Docker | AWS
**Repository:** `rentrader` (GitHub)
**Started:** February 2026

---

## How to Use This Tracker

- ✅ = Completed
- 🔄 = In Progress
- ⬜ = Not Started
- Each phase has **learning objectives**, **tasks**, and a **GitHub milestone/branch**

---

## 📋 PHASE 0: Project Setup & Foundations
**Branch:** `phase-0/project-setup`
**Goal:** Set up the development environment, project structure, and CI basics.

| # | Task | Status |
|---|------|--------|
| 0.1 | Install prerequisites (.NET 8 SDK, Node.js 20+, Docker Desktop, Git, VS Code) | ⬜ |
| 0.2 | Create GitHub repository `rentrader` with README, .gitignore, LICENSE | ⬜ |
| 0.3 | Scaffold .NET 8 Web API project (Clean Architecture structure) | ⬜ |
| 0.4 | Scaffold React + TypeScript frontend with Vite | ⬜ |
| 0.5 | Set up monorepo folder structure (`/api`, `/web`, `/docker`, `/docs`) | ⬜ |
| 0.6 | Create Docker Compose for local development (API + DB + Frontend) | ⬜ |
| 0.7 | Configure ESLint, Prettier (frontend) and .editorconfig (backend) | ⬜ |
| 0.8 | First commit & push to GitHub | ⬜ |

**🎓 You'll Learn:** Solution architecture, monorepo patterns, Docker basics, dev environment setup

---

## 📋 PHASE 1: Backend Core — API & Database
**Branch:** `phase-1/backend-core`
**Goal:** Build the .NET Web API with Entity Framework, PostgreSQL, and core data models.

| # | Task | Status |
|---|------|--------|
| 1.1 | Design database schema (Users, Properties, Listings, Images, Amenities) | ⬜ |
| 1.2 | Set up Entity Framework Core with PostgreSQL (Npgsql) | ⬜ |
| 1.3 | Create domain models and entity configurations | ⬜ |
| 1.4 | Implement Repository pattern + Unit of Work | ⬜ |
| 1.5 | Build CRUD endpoints for Properties (Controllers) | ⬜ |
| 1.6 | Add pagination, filtering, and sorting to listing queries | ⬜ |
| 1.7 | Set up AutoMapper for DTO mapping | ⬜ |
| 1.8 | Configure Swagger/OpenAPI documentation | ⬜ |
| 1.9 | Write unit tests for services (xUnit + Moq) | ⬜ |
| 1.10 | Database migrations & seed data | ⬜ |

**🎓 You'll Learn:** Clean Architecture, EF Core, REST API design, Repository pattern, testing

---

## 📋 PHASE 2: Authentication & Authorization
**Branch:** `phase-2/auth`
**Goal:** Implement JWT authentication with role-based access (Renter, Landlord, Admin).

| # | Task | Status |
|---|------|--------|
| 2.1 | Set up ASP.NET Identity with custom User model | ⬜ |
| 2.2 | Implement JWT token generation & refresh tokens | ⬜ |
| 2.3 | Create Auth endpoints (Register, Login, Refresh, Logout) | ⬜ |
| 2.4 | Add role-based authorization (Renter, Landlord, Admin) | ⬜ |
| 2.5 | Implement email confirmation flow (SendGrid or similar) | ⬜ |
| 2.6 | Add password reset functionality | ⬜ |
| 2.7 | Secure API endpoints with [Authorize] attributes | ⬜ |
| 2.8 | Write integration tests for auth flow | ⬜ |

**🎓 You'll Learn:** JWT, ASP.NET Identity, RBAC, OAuth concepts, security best practices

---

## 📋 PHASE 3: Frontend Foundation — React UI
**Branch:** `phase-3/frontend-foundation`
**Goal:** Build the React app shell, routing, state management, and core UI components.

| # | Task | Status |
|---|------|--------|
| 3.1 | Set up React Router v6 with route structure | ⬜ |
| 3.2 | Install & configure Tailwind CSS v4 | ⬜ |
| 3.3 | Build design system (colors, typography, spacing — Rentrader brand) | ⬜ |
| 3.4 | Create layout components (Navbar, Footer, Sidebar, Container) | ⬜ |
| 3.5 | Build reusable UI components (Button, Input, Card, Modal, Toast) | ⬜ |
| 3.6 | Set up Axios/Fetch API service layer with interceptors | ⬜ |
| 3.7 | Implement auth context (login, register, token management) | ⬜ |
| 3.8 | Create protected route wrapper | ⬜ |
| 3.9 | Build Login & Registration pages | ⬜ |
| 3.10 | Set up React Query (TanStack Query) for server state | ⬜ |

**🎓 You'll Learn:** React patterns, component architecture, state management, API integration

---

## 📋 PHASE 4: Property Listings — The Core Feature
**Branch:** `phase-4/listings`
**Goal:** Build the full property listing experience — search, browse, view details.

| # | Task | Status |
|---|------|--------|
| 4.1 | Build Home/Landing page with search bar and featured listings | ⬜ |
| 4.2 | Create Search Results page with map + list split view | ⬜ |
| 4.3 | Integrate a map library (Mapbox GL or Google Maps) | ⬜ |
| 4.4 | Build Property Card component with image carousel | ⬜ |
| 4.5 | Implement advanced filters (price, beds, baths, pet-friendly, etc.) | ⬜ |
| 4.6 | Build Property Detail page (gallery, description, amenities, map) | ⬜ |
| 4.7 | Add search API endpoint with geospatial queries (PostGIS) | ⬜ |
| 4.8 | Implement infinite scroll / pagination on results | ⬜ |
| 4.9 | Build "Save/Favorite" property feature | ⬜ |
| 4.10 | Add responsive design for mobile/tablet | ⬜ |

**🎓 You'll Learn:** Maps integration, geospatial queries, search UX patterns, responsive design

---

## 📋 PHASE 5: Landlord Dashboard — Property Management
**Branch:** `phase-5/landlord-dashboard`
**Goal:** Let landlords list, manage, and track their rental properties.

| # | Task | Status |
|---|------|--------|
| 5.1 | Build Landlord Dashboard layout with sidebar navigation | ⬜ |
| 5.2 | Create "Add Property" multi-step form (details, photos, pricing) | ⬜ |
| 5.3 | Implement image upload with AWS S3 (pre-signed URLs) | ⬜ |
| 5.4 | Build property management table (edit, deactivate, delete) | ⬜ |
| 5.5 | Add listing analytics (views, saves, contact requests) | ⬜ |
| 5.6 | Implement image optimization & thumbnail generation | ⬜ |
| 5.7 | Build "Edit Property" page with draft/publish workflow | ⬜ |

**🎓 You'll Learn:** File uploads, AWS S3, multi-step forms, dashboard UX, image processing

---

## 📋 PHASE 6: Messaging & Contact System
**Branch:** `phase-6/messaging`
**Goal:** Build real-time messaging between renters and landlords.

| # | Task | Status |
|---|------|--------|
| 6.1 | Design messaging data model (Conversations, Messages) | ⬜ |
| 6.2 | Build messaging API endpoints | ⬜ |
| 6.3 | Implement SignalR hub for real-time messaging | ⬜ |
| 6.4 | Build chat UI (inbox, conversation thread, compose) | ⬜ |
| 6.5 | Add "Contact Landlord" flow from property detail page | ⬜ |
| 6.6 | Implement notification badges and unread counts | ⬜ |
| 6.7 | Add email notifications for new messages | ⬜ |

**🎓 You'll Learn:** WebSockets, SignalR, real-time architecture, notification systems

---

## 📋 PHASE 7: Reviews, Ratings & User Profiles
**Branch:** `phase-7/reviews-profiles`
**Goal:** Add social proof and user identity features.

| # | Task | Status |
|---|------|--------|
| 7.1 | Build user profile pages (renter & landlord views) | ⬜ |
| 7.2 | Implement review/rating system for properties | ⬜ |
| 7.3 | Add landlord rating system | ⬜ |
| 7.4 | Build review moderation for admins | ⬜ |
| 7.5 | Create "Rental History" for renters | ⬜ |
| 7.6 | Add profile photo upload | ⬜ |

**🎓 You'll Learn:** Rating systems, content moderation, user-generated content patterns

---

## 📋 PHASE 8: DevOps & Deployment
**Branch:** `phase-8/devops`
**Goal:** Containerize, set up CI/CD, and deploy to AWS.

| # | Task | Status |
|---|------|--------|
| 8.1 | Write production Dockerfiles (API + Frontend) | ⬜ |
| 8.2 | Set up GitHub Actions CI pipeline (build, test, lint) | ⬜ |
| 8.3 | Set up AWS infrastructure (ECR, ECS/Fargate or EC2) | ⬜ |
| 8.4 | Configure RDS PostgreSQL on AWS | ⬜ |
| 8.5 | Set up S3 + CloudFront for static assets & images | ⬜ |
| 8.6 | Implement CD pipeline (auto-deploy on merge to main) | ⬜ |
| 8.7 | Set up environment variables & secrets management | ⬜ |
| 8.8 | Configure custom domain + SSL with Route 53 & ACM | ⬜ |
| 8.9 | Add health checks and basic monitoring (CloudWatch) | ⬜ |
| 8.10 | Set up staging vs production environments | ⬜ |

**🎓 You'll Learn:** Docker, CI/CD, AWS services, infrastructure as code, deployment strategies

---

## 📋 PHASE 9: Advanced Features & Polish
**Branch:** `phase-9/advanced`
**Goal:** Add premium features that make Rentrader production-worthy.

| # | Task | Status |
|---|------|--------|
| 9.1 | Implement full-text search with Elasticsearch (or PostgreSQL FTS) | ⬜ |
| 9.2 | Add application/lease request workflow | ⬜ |
| 9.3 | Build admin panel (user management, content moderation) | ⬜ |
| 9.4 | Implement caching with Redis | ⬜ |
| 9.5 | Add SEO optimization (meta tags, sitemap, SSR considerations) | ⬜ |
| 9.6 | Implement rate limiting & API security hardening | ⬜ |
| 9.7 | Add analytics dashboard (property views, market trends) | ⬜ |
| 9.8 | Performance optimization (lazy loading, code splitting, image CDN) | ⬜ |
| 9.9 | Accessibility audit & WCAG compliance | ⬜ |
| 9.10 | Final polish, bug fixes, documentation | ⬜ |

**🎓 You'll Learn:** Search engines, caching, security, SEO, performance optimization

---

## 🗂️ Project Architecture Overview

```
rentrader/
├── api/                          # .NET 8 Backend
│   ├── Rentrader.API/            # Web API (Controllers, Middleware)
│   ├── Rentrader.Application/    # Business logic, Services, DTOs
│   ├── Rentrader.Domain/         # Entities, Interfaces, Value Objects
│   ├── Rentrader.Infrastructure/ # EF Core, Repos, External Services
│   └── Rentrader.Tests/          # Unit & Integration Tests
├── web/                          # React Frontend
│   ├── src/
│   │   ├── components/           # Reusable UI components
│   │   ├── pages/                # Route pages
│   │   ├── hooks/                # Custom hooks
│   │   ├── services/             # API service layer
│   │   ├── store/                # State management
│   │   ├── types/                # TypeScript types
│   │   └── utils/                # Helpers
│   └── public/
├── docker/                       # Docker configs
│   ├── docker-compose.yml
│   ├── api.Dockerfile
│   └── web.Dockerfile
├── .github/
│   └── workflows/                # CI/CD pipelines
├── docs/                         # Documentation
│   ├── api-spec.md
│   ├── database-schema.md
│   └── architecture.md
├── RENTRADER_CURRICULUM.md       # ← This file (your roadmap)
└── README.md
```

---

## 🔧 Tech Stack Reference

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Backend** | .NET 8, C# | Web API, business logic |
| **Frontend** | React 18, TypeScript, Vite | User interface |
| **Styling** | Tailwind CSS | Utility-first styling |
| **Database** | PostgreSQL + PostGIS | Data storage + geospatial |
| **ORM** | Entity Framework Core | Database access |
| **Auth** | ASP.NET Identity + JWT | Authentication |
| **Real-time** | SignalR | WebSocket messaging |
| **File Storage** | AWS S3 | Image/file uploads |
| **Caching** | Redis | Performance optimization |
| **Search** | PostgreSQL FTS / Elasticsearch | Full-text search |
| **Maps** | Mapbox GL JS | Interactive maps |
| **State Mgmt** | TanStack Query + Context | Server & client state |
| **Testing** | xUnit, Moq, React Testing Lib | Automated tests |
| **CI/CD** | GitHub Actions | Build & deploy pipeline |
| **Containers** | Docker, Docker Compose | Dev & prod environments |
| **Cloud** | AWS (ECS, RDS, S3, CloudFront) | Production hosting |

---

## 📌 Current Status

**Current Phase:** Phase 0 — Project Setup & Foundations
**Last Session:** February 24, 2026
**Next Task:** 0.1 — Install prerequisites

---

*Copy this file into your project root. Update the status checkboxes as you complete each task. When you return to continue, just share this file or tell Claude which phase/task you're on!*
