# Building Real Projects

Build complete, production-ready projects with Cursor AI assistance.

## Full-Stack Applications

Build complete applications with frontend, backend, and database.

### Project Structure

```bash
# Initialize project structure
cursor-agent "create a full-stack project structure for a task management app with: React frontend, Node.js backend, PostgreSQL database, authentication, and API integration"
```

### Step-by-Step Development

#### 1. Database Schema

```bash
# Design database schema
cursor-agent "design database schema for task management app: users, tasks, projects, tags. Include relationships and constraints."

# Create migrations
cursor-agent "create database migrations for the schema using Prisma/Knex/TypeORM"
```

#### 2. Backend API

```bash
# Implement API endpoints
cursor-agent "implement REST API for tasks: GET /tasks, POST /tasks, PUT /tasks/:id, DELETE /tasks/:id. Include authentication, validation, and error handling."

# Add business logic
cursor-agent "implement task assignment logic: assign task to user, update task status, filter tasks by project"
```

#### 3. Frontend Components

```bash
# Build UI components
cursor-agent "create React components for task management: TaskList, TaskItem, TaskForm, ProjectSelector. Include state management and API integration."

# Add features
cursor-agent "implement task filtering, sorting, and search functionality in the frontend"
```

#### 4. Integration

```bash
# Connect frontend to backend
cursor-agent "integrate frontend components with backend API. Handle loading states, errors, and success feedback."

# Add real-time updates
cursor-agent "implement real-time task updates using WebSockets or Server-Sent Events"
```

## API Development

Build robust REST and GraphQL APIs.

### REST API

```bash
# Design API structure
cursor-agent "design REST API for e-commerce: products, orders, users, payments. Follow RESTful conventions and include versioning."

# Implement endpoints
cursor-agent "implement REST API endpoints with: proper HTTP methods, status codes, request/response formats, error handling, and documentation"
```

### GraphQL API

```bash
# Design GraphQL schema
cursor-agent "design GraphQL schema for blog platform: User, Post, Comment types with queries and mutations"

# Implement resolvers
cursor-agent "implement GraphQL resolvers with: data fetching, error handling, authentication, and performance optimization"
```

### API Best Practices

```bash
# Add features
cursor-agent "add to API: pagination, filtering, sorting, rate limiting, caching, and API documentation (OpenAPI/Swagger)"
```

## Database Schema Design

Design efficient, normalized database schemas.

### Schema Design Process

```bash
# Analyze requirements
REQUIREMENTS="E-commerce platform needs: products, categories, users, orders, payments, reviews"

cursor-agent "design normalized database schema for: $REQUIREMENTS. Include: tables, relationships, indexes, and constraints."
```

### Implementation

```bash
# Create migrations
cursor-agent "create database migrations using Prisma. Include: table creation, relationships, indexes, and seed data."

# Optimize
cursor-agent "analyze database schema and suggest optimizations: indexes for common queries, denormalization where appropriate, partitioning strategies"
```

### ACID Compliance

```bash
# Ensure data integrity
cursor-agent "implement transaction handling for order processing: ensure atomicity when creating order and updating inventory"
```

## Authentication & Authorization

Implement secure user management.

### Authentication

```bash
# Implement JWT authentication
cursor-agent "implement JWT-based authentication: user registration, login, token generation, token validation, password hashing"

# Add OAuth
cursor-agent "add OAuth2 authentication with Google and GitHub providers"
```

### Authorization

```bash
# Implement role-based access control
cursor-agent "implement RBAC: roles (admin, user, guest), permissions, middleware for route protection"

# Add resource-level authorization
cursor-agent "implement resource-level authorization: users can only access their own resources"
```

## Deployment & Scaling

Deploy applications to production.

### Containerization

```bash
# Create Docker setup
cursor-agent "create Docker configuration: Dockerfile for backend, Dockerfile for frontend, docker-compose.yml for local development"

# Optimize images
cursor-agent "optimize Docker images: multi-stage builds, minimal base images, layer caching"
```

### CI/CD Pipeline

```bash
# Set up CI/CD
cursor-agent "create GitHub Actions workflow: run tests, build Docker images, deploy to staging, deploy to production on tag"
```

### Deployment

```bash
# Deploy to cloud
cursor-agent "create deployment configuration for: AWS/Heroku/Vercel. Include: environment variables, database setup, SSL certificates"
```

### Scaling

```bash
# Plan for scale
cursor-agent "design scaling strategy: horizontal scaling, load balancing, database replication, caching strategy, CDN setup"
```

## Complete Project Example

### E-commerce Backend

```bash
#!/bin/bash

PROJECT="ecommerce-backend"

# Step 1: Database
cursor-agent "design database schema for e-commerce: products, categories, users, orders, order_items, payments"

# Step 2: API
cursor-agent "implement REST API for products: CRUD operations, filtering, pagination, search"

# Step 3: Authentication
cursor-agent "implement JWT authentication: register, login, protected routes"

# Step 4: Orders
cursor-agent "implement order processing: create order, update inventory, process payment"

# Step 5: Testing
cursor-agent "write comprehensive tests: unit tests, integration tests, E2E tests"

# Step 6: Documentation
cursor-agent "generate API documentation: OpenAPI spec, endpoint descriptions, request/response examples"

# Step 7: Deployment
cursor-agent "create deployment configuration: Docker, environment variables, CI/CD pipeline"
```

## Project Checklist

When building a real project, ensure:

- [ ] Database schema designed and implemented
- [ ] API endpoints implemented with proper error handling
- [ ] Authentication and authorization implemented
- [ ] Frontend components built and integrated
- [ ] Tests written (unit, integration, E2E)
- [ ] Error handling implemented throughout
- [ ] Logging and monitoring set up
- [ ] Documentation written
- [ ] Deployment configuration created
- [ ] Security best practices followed
- [ ] Performance optimized
- [ ] Scalability considered

## Best Practices

1. **Start with Architecture**: Design before implementing
2. **Build Incrementally**: Add features one at a time
3. **Test Continuously**: Write tests as you build
4. **Document as You Go**: Don't wait until the end
5. **Consider Production**: Think about deployment from the start
6. **Security First**: Implement security early
7. **Performance Matters**: Optimize as you build
8. **Maintainability**: Write clean, maintainable code

## Next Steps

- Master advanced techniques: [Advanced Techniques](04-Advanced-Techniques.md)
- Practice learning methodology: [Learning Methodology](01-Learning-Methodology.md)
- Understand codebases deeply: [Understanding Codebases](05-Understanding-Codebases.md)

