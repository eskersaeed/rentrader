#!/bin/bash
set -e

# =============================================
# Rentrader Project Setup Script
# Works on: Ubuntu/WSL and macOS
# =============================================

echo "🏠 Setting up Rentrader..."
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_step() {
  echo -e "${BLUE}▶ $1${NC}"
}

print_done() {
  echo -e "${GREEN}✓ $1${NC}"
  echo ""
}

# ── Check prerequisites ──
print_step "Checking prerequisites..."
command -v dotnet >/dev/null 2>&1 || { echo "❌ .NET SDK not found. Install from https://dotnet.microsoft.com"; exit 1; }
command -v node >/dev/null 2>&1 || { echo "❌ Node.js not found. Install from https://nodejs.org"; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "❌ Docker not found. Install Docker Desktop"; exit 1; }
echo "  dotnet $(dotnet --version)"
echo "  node $(node --version)"
echo "  npm $(npm --version)"
echo "  docker $(docker --version | cut -d' ' -f3 | tr -d ',')"
print_done "All prerequisites found"

# ── Scaffold .NET Backend (Clean Architecture) ──
print_step "Scaffolding .NET 8 backend..."

cd api

# Create solution
dotnet new sln -n Rentrader

# Create projects
dotnet new webapi -n Rentrader.API -f net8.0
dotnet new classlib -n Rentrader.Domain -f net8.0
dotnet new classlib -n Rentrader.Application -f net8.0
dotnet new classlib -n Rentrader.Infrastructure -f net8.0
dotnet new xunit -n Rentrader.Tests -f net8.0

# Add projects to solution
dotnet sln add Rentrader.API/Rentrader.API.csproj
dotnet sln add Rentrader.Domain/Rentrader.Domain.csproj
dotnet sln add Rentrader.Application/Rentrader.Application.csproj
dotnet sln add Rentrader.Infrastructure/Rentrader.Infrastructure.csproj
dotnet sln add Rentrader.Tests/Rentrader.Tests.csproj

# Set up project references (Clean Architecture dependency flow)
# API → Application
dotnet add Rentrader.API/Rentrader.API.csproj reference Rentrader.Application/Rentrader.Application.csproj
dotnet add Rentrader.API/Rentrader.API.csproj reference Rentrader.Infrastructure/Rentrader.Infrastructure.csproj

# Application → Domain
dotnet add Rentrader.Application/Rentrader.Application.csproj reference Rentrader.Domain/Rentrader.Domain.csproj

# Infrastructure → Application, Domain
dotnet add Rentrader.Infrastructure/Rentrader.Infrastructure.csproj reference Rentrader.Application/Rentrader.Application.csproj
dotnet add Rentrader.Infrastructure/Rentrader.Infrastructure.csproj reference Rentrader.Domain/Rentrader.Domain.csproj

# Tests → all projects
dotnet add Rentrader.Tests/Rentrader.Tests.csproj reference Rentrader.API/Rentrader.API.csproj
dotnet add Rentrader.Tests/Rentrader.Tests.csproj reference Rentrader.Application/Rentrader.Application.csproj
dotnet add Rentrader.Tests/Rentrader.Tests.csproj reference Rentrader.Domain/Rentrader.Domain.csproj
dotnet add Rentrader.Tests/Rentrader.Tests.csproj reference Rentrader.Infrastructure/Rentrader.Infrastructure.csproj

# Create folder structure in Domain
mkdir -p Rentrader.Domain/{Entities,Interfaces,Enums,Common}
mkdir -p Rentrader.Application/{DTOs,Services,Interfaces,Mappings,Common}
mkdir -p Rentrader.Infrastructure/{Data,Repositories,Services}
mkdir -p Rentrader.API/{Controllers,Middleware}

# Restore packages
dotnet restore

cd ..
print_done "Backend scaffolded"

# ── Scaffold React Frontend ──
print_step "Scaffolding React + TypeScript frontend..."

npm create vite@latest web -- --template react-ts

cd web
npm install

# Install core dependencies
npm install axios react-router-dom @tanstack/react-query

# Install dev dependencies
npm install -D tailwindcss @tailwindcss/vite prettier eslint-config-prettier

# Create folder structure
mkdir -p src/{components/{ui,layout},pages,hooks,services,store,types,utils,assets}

cd ..
print_done "Frontend scaffolded"

# ── Verify ──
print_step "Verifying setup..."

echo "  Building backend..."
cd api && dotnet build --no-restore -q && cd ..
print_done "Backend builds successfully"

echo ""
echo "==========================================="
echo -e "${GREEN}🎉 Rentrader setup complete!${NC}"
echo "==========================================="
echo ""
echo "Next steps:"
echo "  1. cd rentrader"
echo "  2. docker compose up -d        # Start PostgreSQL"
echo "  3. cd api && dotnet run --project Rentrader.API"
echo "  4. cd web && npm run dev"
echo ""
echo "  API:     http://localhost:5000"
echo "  Swagger: http://localhost:5000/swagger"
echo "  Web:     http://localhost:5173"
echo ""
