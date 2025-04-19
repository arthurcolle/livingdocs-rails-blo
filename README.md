# Rails API with OpenAPI/JSON Schema Documentation

This Rails application includes OpenAPI documentation using the rswag gem suite.

## Setup

1. Install dependencies:
```bash
bundle install
```

2. Start the Rails server:
```bash
rails server
```

3. Access the Swagger UI at: http://localhost:3000/api-docs

## API Documentation

The API documentation is generated from RSpec tests located in `spec/requests/api/`.

### Key Endpoints

- `GET /api/v1/items` - List all items
- `GET /api/v1/items/:id` - Get a specific item by ID
- `POST /api/v1/items` - Create a new item

## Updating Documentation

1. Modify the RSpec tests in `spec/requests/api/v1/items_spec.rb`
2. Generate updated Swagger docs:
```bash
bundle exec rake rswag:specs:swaggerize
```

## Adding New API Endpoints

1. Create a new controller in `app/controllers/api/v1/`
2. Add routes in `config/routes.rb`
3. Write RSpec tests for your new API endpoints in `spec/requests/api/v1/`
4. Generate Swagger docs with `bundle exec rake rswag:specs:swaggerize`

## JSON Schema Validation

For request validation using JSON Schema, add validations to your models or controllers and reference them in your RSpec tests.

## Documentation Structure

- `swagger/v1/swagger.yaml` - The generated OpenAPI specification file
- `config/initializers/rswag_api.rb` - API configuration
- `config/initializers/rswag_ui.rb` - UI configuration
- `spec/swagger_helper.rb` - OpenAPI specification configuration