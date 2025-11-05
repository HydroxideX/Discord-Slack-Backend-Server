# Technical Specification

## System Architecture

### Components
1. **Rails Backend Server**

   Main application server handling HTTP requests and WebSocket connections

2. **Database Layer**
   - **MySQL**
     - Primary data store
     - Handles persistent storage of users, chats, and messages
     - Maintains relationships and data integrity

   - **Redis**
     - Purpose: Real-time operations and message numbering
     - Stores chat sequences and temporary data
     - Handles pub/sub for real-time updates

   - **Elasticsearch**
     - Purpose: Full-text search engine
     - Indexes messages for quick search
     - Provides advanced search capabilities

3. **Background Processing**
   - **Sidekiq**
     - Handles asynchronous jobs
     - Manages database write operations
     - Processes message queues

## Data Models

### Chat Model
```ruby
class Chat < ApplicationRecord
  has_many :messages
  has_many :participants

  validates :name, presence: true
  validates :chat_type, inclusion: { in: ['direct', 'group', 'channel'] }
end
```

### Message Model
```ruby
class Message < ApplicationRecord
  belongs_to :chat
  belongs_to :user

  validates :content, presence: true
  validates :sequence_number, presence: true, uniqueness: { scope: :chat_id }
end
```

### ClientApp Model
```ruby
class ClientApp < ApplicationRecord
  has_many :users

  validates :name, presence: true
  validates :api_key, presence: true, uniqueness: true
end
```

## API Endpoints
### Client App Endpoints

```
POST localhost:3000/clientapps/
- Create a new App
- Parameters: name

GET localhost:3000/clientapps
- List all Apps
- No parameters are needed
```

### Chat Endpoints

```
POST localhost:3000/clientapps/${token}/chats
- Create a new chat
- No parameters are needed

GET localhost:3000/clientapps/${token}/chats
- List all chats
- No parameters are needed
```

### Message Endpoints

```
POST localhost:3000/clientapps/${token}/chats/${chat_number}/messages
- Create a new message
- Parameters: content

GET localhost:3000/clientapps/${token}/chats/${chat_number}/messages
- List messages in a chat
- No parameters needed
```

## Background Jobs

### CreateChatJob
- Creates new chat rooms
- Generates initial sequence numbers
- Updates Redis with new chat information

### CreateMessageJob
- Processes new messages
- Updates message sequence numbers in Redis
- Triggers Elasticsearch indexing



## Deployment Configuration

### Docker Services
- Rails application container
- MySQL container
- Redis container
- Elasticsearch container
- Sidekiq container

### Scripts

#### wait.sh
This script is crucial for proper container orchestration and ensures services start in the correct order:
1. Waits for MySQL to be fully operational
2. Waits for Elasticsearch to be healthy
3. Performs initial setup tasks:
4. Starts the Rails server

#### waitRails.sh
This script is specifically for the Sidekiq worker container:
1. Waits for the main Rails application to be available
2. Starts Sidekiq with the configured settings

These scripts ensure proper service dependencies and prevent race conditions during container startup, which is essential for the distributed nature of the application.
