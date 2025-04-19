# Ruby Autonomous Agents

This extension adds autonomous agent capabilities to the application, allowing users to create, configure, and run AI agents that can perform various tasks.

## Features

- Create and manage AI agents with custom configurations
- Configure agent capabilities (memory, internet access, file access, tools)
- Execute different types of tasks:
  - Chat: Have conversations with the agent
  - Analyze: Ask the agent to analyze content
  - Generate: Generate content based on prompts
  - Research: Search and synthesize information
  - Execute: Perform actions with tools
- View task history and results
- API endpoints for programmatic access

## Usage

### Creating an Agent

1. Navigate to the Agents page
2. Click "Create New Agent"
3. Configure the agent:
   - Name: A unique name for the agent
   - Description: What the agent's purpose is
   - Model: The underlying AI model (GPT-4, Claude-3, etc.)
   - Configuration: Customize the model parameters
   - Capabilities: Enable memory, internet access, tools, etc.
4. Save the agent

### Running Tasks

1. Open an agent's details page
2. Select a task type from the dropdown
3. Fill in the task-specific inputs
4. Click "Execute Task"
5. View the result when processing completes

### Task Types

- **Chat**: Have a conversation with the agent by sending messages
- **Analyze**: Ask the agent to analyze content and provide insights
- **Generate**: Create content based on a prompt with optional guidelines and format
- **Research**: Search for information with custom depth (requires internet access capability)
- **Execute**: Run actions with specific tools (requires tool capabilities)

## API

### Endpoints

- `GET /api/v1/agents`: List all agents for the current user
- `GET /api/v1/agents/:id`: Get agent details and recent tasks
- `POST /api/v1/agents`: Create a new agent
- `PUT /api/v1/agents/:id`: Update an agent
- `DELETE /api/v1/agents/:id`: Delete an agent
- `POST /api/v1/agents/:id/execute`: Execute a task with the agent

- `GET /api/v1/agents/:agent_id/tasks`: List all tasks for an agent
- `GET /api/v1/agents/:agent_id/tasks/:id`: Get task details
- `POST /api/v1/agents/:agent_id/tasks`: Create a new task
- `DELETE /api/v1/agents/:agent_id/tasks/:id`: Delete a task

### Authentication

API requests must include a valid authentication token.

## Implementation

The autonomous agent system is built with the following components:

- `Agent` model: Stores agent configuration and capabilities
- `AgentTask` model: Represents tasks executed by agents
- `AgentTaskWorker`: Processes tasks asynchronously with Sidekiq
- `AgentService`: Core service that processes different task types
- Task Processors: Specialized processors for each task type

## Architecture

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Controller │────▶│  Agent      │────▶│  AgentTask  │
│             │     │             │     │             │
└─────────────┘     └─────────────┘     └──────┬──────┘
                                               │
                                               ▼
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  OpenAI API │◀───▶│  Task       │◀────│  Agent Task │
│  Claude API │     │  Processor  │     │  Worker     │
└─────────────┘     └─────────────┘     └─────────────┘
```

## Extending

### Adding New Task Types

1. Add a new processor class in `AgentService`
2. Update the UI to support the new task type
3. Add any necessary capabilities or configuration options

### Adding New Capabilities

1. Update the `Agent` model capabilities schema
2. Add UI controls for the new capability
3. Implement the capability in relevant task processors

## Future Improvements

- Long-term memory with vector database integration
- Multi-agent collaboration
- Custom tool development framework
- Advanced scheduling and recurring tasks
- Fine-tuning and feedback mechanisms