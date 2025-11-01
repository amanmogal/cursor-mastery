# Backend Developer Agent - User Prompts

Example prompts for using the Backend Developer Agent.

## API Development

### Create REST API Endpoint

```
Implement a REST API endpoint GET /api/users/:id that:
- Returns user data for the given ID
- Returns 404 if user not found
- Includes proper error handling
- Follows RESTful conventions
```

### Create Full CRUD API

```
Create a complete CRUD API for products:
- GET /api/products (list all, with pagination)
- GET /api/products/:id (get single product)
- POST /api/products (create new product)
- PUT /api/products/:id (update product)
- DELETE /api/products/:id (delete product)

Include validation, error handling, and authentication middleware.
```

### Implement GraphQL API

```
Design and implement a GraphQL API for a blog platform:
- User type with queries and mutations
- Post type with relationships
- Comment type with nested queries
- Include authentication and authorization
```

## Database Operations

### Create Database Migration

```
Create a database migration for a user profiles table:
- Fields: id, userId, bio, avatar, location, website
- Foreign key relationship to users table
- Indexes for common queries
- Include rollback migration
```

### Optimize Database Query

```
Optimize this database query for performance:
[insert query]

Analyze execution plan and suggest improvements including indexes.
```

### Implement Database Transactions

```
Implement order processing with database transactions:
- Create order record
- Update inventory for each item
- Process payment
- Ensure atomicity - rollback on any failure
```

## Authentication & Authorization

### Implement JWT Authentication

```
Implement JWT-based authentication:
- User registration endpoint
- Login endpoint that returns JWT
- Middleware to verify JWT on protected routes
- Token refresh mechanism
```

### Add Role-Based Access Control

```
Implement RBAC system:
- Roles: admin, user, guest
- Permissions: read, write, delete
- Middleware to check permissions
- Protect routes based on roles
```

### Implement OAuth Integration

```
Add OAuth2 authentication with Google:
- OAuth flow implementation
- User creation/linking on first login
- Token management
- Error handling
```

## Business Logic

### Implement Complex Business Logic

```
Implement order processing logic:
- Validate order items and quantities
- Calculate totals with taxes and discounts
- Check inventory availability
- Process payment
- Send confirmation email
- Handle errors at each step
```

### Add Validation Layer

```
Create input validation middleware:
- Validate request body against schema
- Return clear error messages
- Handle validation errors gracefully
- Support nested object validation
```

## Performance & Optimization

### Optimize API Performance

```
Optimize this API endpoint for performance:
[insert endpoint code]

Include: database query optimization, caching strategy, response compression.
```

### Implement Caching

```
Implement caching for user data:
- Cache user lookups in Redis
- Implement cache invalidation
- Handle cache misses
- Set appropriate TTL
```

## Error Handling

### Implement Comprehensive Error Handling

```
Implement error handling system:
- Custom error classes
- Error middleware
- Proper HTTP status codes
- Error logging
- User-friendly error messages
```

## Testing

### Write API Tests

```
Write comprehensive tests for the user API:
- Unit tests for business logic
- Integration tests for endpoints
- Test error cases
- Test authentication/authorization
```

## Integration

### Integrate External API

```
Integrate with payment processing API:
- Handle API calls and responses
- Implement retry logic
- Error handling
- Logging and monitoring
```

