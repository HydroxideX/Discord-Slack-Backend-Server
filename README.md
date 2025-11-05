# Discord-Slack Backend Server

A Ruby on Rails backend server that provides chat functionality with features similar to Discord and Slack.

## Prerequisites

- Docker
- Docker Compose

## Getting Started

### Installation and Setup

You can run the server using Docker Compose in one of two ways:

1. Build and run separately:
```bash
docker compose build
docker compose up
```

2. Build and run in one command:
```bash
docker compose up --build
```

## Architecture Components

### Core Components

- **Ruby on Rails Backend**: Implements chat models and controllers
- **Redis**: Used for persistent numbering of chats and messages
- **MySQL**: Primary database for storing application data
- **Sidekiq**: Handles asynchronous job processing for database operations
- **Elasticsearch**: Powers advanced search capabilities and message indexing

### Key Features

- Chat room creation and management
- Message handling system
- Asynchronous job processing
- Persistent message numbering
- Real-time message delivery

## Technical Implementation

### Models and Controllers
- Ruby files implementing chat functionality
- RESTful API endpoints for chat operations
- Message handling and routing

### Database Structure
- MySQL for persistent data storage
- Redis for real-time operations and message numbering
- Elasticsearch for full-text search and message indexing capabilities

### Background Processing
- Sidekiq integration for asynchronous operations
- Optimized database write operations
- Job queue management

## Future Development Roadmap

1. Message Management
   - Implement message editing functionality
   - Add message deletion capability

2. User Interface
   - Implement responsive design

## Contributing

Feel free to contribute to this project by submitting pull requests or creating issues for bugs and feature requests.

## License

This project is licensed under the terms included in the LICENSE file.
