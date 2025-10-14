# Trailblazer Integration for Post Validation

This project implements Trailblazer for validating posts without full ActiveRecord models.

## Structure

- `app/concepts/posts/contract/post_contract.rb` - Reform contract for post validation
- `app/concepts/posts/operations/create.rb` - Trailblazer operation for creating posts
- `app/models/post.rb` - Basic ActiveModel for the post entity
- `app/controllers/posts_controller.rb` - Controller using Trailblazer operations

## Features

- Validates post title, content, and author fields
- Uses Reform for form validation
- Uses Trailblazer operations for business logic flow
- Proper Rails integration with params handling

## Endpoints

- `GET /posts/new` - Shows the post creation form
- `POST /posts` - Creates a new post with validation

## Testing

Run the tests with:
```bash
bundle exec rake test test/concepts/posts/
bundle exec rake test test/controllers/posts_controller_test.rb
```

## Usage

The Trailblazer pattern separates business logic from the controller, providing:

- Clean separation of concerns
- Reusable business logic
- Easy testability
- Proper validation flow