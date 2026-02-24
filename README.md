# 🏠 Rentrader

A full-stack rental property marketplace — inspired by Zillow Rentals.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | .NET 8 Web API (C#) |
| Frontend | React 18 + TypeScript + Vite |
| Database | PostgreSQL + PostGIS |
| Styling | Tailwind CSS |
| Auth | ASP.NET Identity + JWT |
| Real-time | SignalR |
| Storage | AWS S3 |
| Containers | Docker + Docker Compose |
| CI/CD | GitHub Actions |
| Cloud | AWS (ECS, RDS, S3, CloudFront) |

## Project Structure

```
rentrader/
├── api/                        # .NET 8 Backend (Clean Architecture)
│   ├── Rentrader.API/          # Controllers, Middleware, Config
│   ├── Rentrader.Application/  # Services, DTOs, Interfaces
│   ├── Rentrader.Domain/       # Entities, Value Objects, Enums
│   ├── Rentrader.Infrastructure/ # EF Core, Repositories, External Services
│   └── Rentrader.Tests/        # Unit & Integration Tests
├── web/                        # React Frontend
├── docker/                     # Docker configs
├── docs/                       # Documentation
└── .github/workflows/          # CI/CD pipelines
```

## Prerequisites

- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
- [Node.js 20+](https://nodejs.org/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Git](https://git-scm.com/)

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/rentrader.git
cd rentrader
```

### 2. Start with Docker Compose (recommended)

```bash
docker compose -f docker/docker-compose.yml up -d
```

This starts the API, frontend, and PostgreSQL database.

- **Frontend:** http://localhost:5173
- **API:** http://localhost:5000
- **Swagger:** http://localhost:5000/swagger

### 3. Or run manually

**Backend:**
```bash
cd api/Rentrader.API
dotnet restore
dotnet run
```

**Frontend:**
```bash
cd web
npm install
npm run dev
```

## Contributing

1. Create a feature branch from `main`
2. Make your changes
3. Open a pull request

## License

MIT
