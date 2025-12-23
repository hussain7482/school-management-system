# School Management System

A multi-tenant Rails application for managing schools, courses, batches, and student enrollments.

## Features

- **Role-based access control** with three user roles:
  - **Admin**: Manages schools and school administrators
  - **School Admin**: Manages courses, batches, and approves student enrollments
  - **Student**: Enrolls in batches and views classmates

- **Core functionality**:
  - School management
  - Course and batch management
  - Student enrollment system with approval workflow
  - Classmate directory

## Tech Stack

- **Ruby on Rails** 8.1.1
- **PostgreSQL** database
- **Devise** for authentication
- **Pundit** for authorization
- **Tailwind CSS** for styling
- **RSpec** for testing

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Set up the database:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

3. Start the server:
   ```bash
   bin/dev
   ```

## Testing

Run the test suite:
```bash
bundle exec rspec
```

