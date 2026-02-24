# Rentrader Architecture

## Overview

Rentrader follows **Clean Architecture** principles, with the following dependency flow:

```
API → Application → Domain
         ↑
Infrastructure
```

## Layers

### Domain (innermost)
- Entity models (Property, User, Listing, etc.)
- Interfaces (repository contracts)
- Enums and value objects
- Zero external dependencies

### Application
- Business logic and services
- DTOs (Data Transfer Objects)
- Interface definitions for infrastructure
- Depends only on Domain

### Infrastructure
- Entity Framework Core (database access)
- Repository implementations
- External service integrations (S3, email, etc.)
- Depends on Application and Domain

### API (outermost)
- Controllers and endpoints
- Middleware (auth, error handling, logging)
- Dependency injection configuration
- Depends on Application and Infrastructure

## Database

- **PostgreSQL 16** with **PostGIS** extension for geospatial queries
- Managed via Entity Framework Core migrations
- Connection string configured via environment variables

## Authentication

- ASP.NET Identity for user management
- JWT Bearer tokens for API authentication
- Refresh token rotation for security
- Role-based access: Renter, Landlord, Admin
