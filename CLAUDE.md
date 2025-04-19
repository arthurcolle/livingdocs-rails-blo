# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

- Start server: `rails server` or `rails s`
- Run all tests: `bundle exec rspec`
- Run single test: `bundle exec rspec spec/path/to/file_spec.rb:LINE_NUMBER`
- Lint code: `bundle exec rubocop`
- Fix auto-correctable lint issues: `bundle exec rubocop -a`
- Generate Swagger docs: `bundle exec rake rswag:specs:swaggerize`
- Create database: `bundle exec rails db:create`
- Run migrations: `bundle exec rails db:migrate`
- Run seeds: `bundle exec rails db:seed`

## Style Guidelines

- Follow the Rails way: convention over configuration
- Use 2 spaces for indentation
- Maximum line length: 100 characters
- Prefer single quotes for string literals unless interpolation is needed
- Comment complex methods with a brief description
- Include explicit return statements for clarity where appropriate
- ActiveRecord model validations should appear at the top of class definitions
- Avoid unnecessary memoization with instance variables
- Add appropriate error handling with specific error classes
- Follow RESTful controller conventions