 # INDEX.md

 ## Overview
 This document outlines a comprehensive plan to transform the current prototype into a fully featured research platform UI. Key goals:
 - Manage prompts, agents, organizations, teams
 - Define and run pipelines & dataflows (email hooks, real-time messaging)
 - Support bulk operations across all entities
 - Track every action as a Timeline Event with embedded context
 - Prepare for future money hooks (ledger, credits, debits)

 ## Table of Contents
 1. Navigation & Layout
 2. Core Entities & Workflows
    2.1 Prompts
    2.2 Agents
    2.3 Organizations & Teams
    2.4 Pipelines & Dataflows
    2.5 Bulk Operations
    2.6 Money Hooks (Future)
 3. Timeline Events System
    3.1 Event Model & Schema
    3.2 Instrumentation Points
    3.3 Storage & Retrieval
    3.4 UI Components (Timeline Viewer)
 4. Feature UIs
    4.1 Prompt Management UI
    4.2 Agent Dashboard UI
    4.3 Organization & Team Administration
    4.4 Pipeline Builder & Monitor
    4.5 Bulk Operations Console
 5. Technology & Architecture
 6. Design Guidelines & Next Steps

 ---

 ## 1. Navigation & Layout
 - **Global Layout**: persistent sidebar, header bar, main content area
   - Sidebar sections: Dashboard, Prompts, Agents, Organizations, Teams, Pipelines, Bulk Ops, Timeline
   - Header: global search, user menu, notifications
 - **Responsive Design**: Tailwind CSS and utility-first classes
 - **Routing**: Rails routes mapped to React/Stimulus controllers for each section

 ## 2. Core Entities & Workflows

 ### 2.1 Prompts
 - CRUD interface: list, filter, create, edit, versioning
 - Run prompt: modal or run page showing input/output, logs
 - Link each run to a Timeline Event with parameters and results

 ### 2.2 Agents
 - Agent registry: list, health status, system prompt, policies
 - Task queue view: real-time updates, retry, cancel
 - Detailed logs per task, anchored in Timeline

 ### 2.3 Organizations & Teams
 - Organization settings: profile, API keys, billing (future)
 - Team management: member invites, roles, permissions
 - Activity feed in org context

 ### 2.4 Pipelines & Dataflows
 - Visual pipeline builder: drag-and-drop nodes (email, webhook, LLM, transform)
 - Pipeline list/status: activate/deactivate, versioning
 - Execution detail: run history, logs, errors in Timeline

 ### 2.5 Bulk Operations
 - Multi-entity actions: bulk create, update, delete across Prompts, Agents, Teams, etc.
 - CSV import/export, templated operations
 - Batch run and monitor with aggregated progress
 - Emit a single Timeline Event per batch operation with summary

 ### 2.6 Money Hooks (Future)
 - Ledger accounts, credits, debits UI under Financials
 - Transaction flow: purchase API credits, invoice tracking
 - Timeline events for all financial transactions

 ## 3. Timeline Events System

 ### 3.1 Event Model & Schema
 - Table: `timeline_events` with columns: id, actor_id, event_type, context (JSONB), occurred_at
 - Supported `event_type` enumerations for every action (create_prompt, run_prompt, agent_invoked, bulk_op, pipeline_triggered, financial_transaction, etc.)

 ### 3.2 Instrumentation Points
 - Controller actions: after_create, after_update callbacks
 - Service layer: wrap core operations to emit `TimelineEvent.create!(...)`
 - Background jobs: log job start, success, failure as events

 ### 3.3 Storage & Retrieval
 - Index on `occurred_at` and `actor_id` for fast queries
 - API endpoints: `/timeline_events` with filters (actor, type, date range)
 - Support GraphQL query for timeline

 ### 3.4 UI Components (Timeline Viewer)
 - Global timeline page: infinite scroll, grouped by day
 - Entity-specific timeline panels: embed on Prompt, Agent, Organization pages
 - Event details modal: show `context` JSON in UI-friendly format

 ## 4. Feature UIs

 ### 4.1 Prompt Management UI
 - Sidebar filter (tags, projects, teams)
 - Table view with inline actions (run, edit, delete)
 - Run prompt page: code editor for variables, live output, history timeline

 ### 4.2 Agent Dashboard UI
 - Agent overview cards: status, recent tasks
 - Task list per agent with filter by state
 - Agent edit form: system prompt, variables, triggers

 ### 4.3 Organization & Team Administration
 - Organization home: summary metrics, recent timeline events
 - Team detail page: member list, role assignment
 - Admin settings: API keys, webhooks, billing stub

 ### 4.4 Pipeline Builder & Monitor
 - Canvas-based node editor (React flow or similar)
 - Node palette: LLM, HTTP, Email, Slack, Transform
 - Execution panel: live logs, retry on failure, timeline integration

 ### 4.5 Bulk Operations Console
 - Wizard UI: select entity, configure operation, preview changes
 - Progress bar for batch
 - Results summary with success/failure counts, links to detailed timeline events

 ## 5. Technology & Architecture
 - **Backend**: Ruby on Rails API, ActiveRecord models, ActiveJob for background tasks
 - **Frontend**: Stimulus controllers for simple UIs, React components for complex flows
 - **Styling**: Tailwind CSS utility classes, shared design system
 - **State Management**: use Stimulus Reflex/Alpine or Redux where appropriate
 - **Realtime**: ActionCable for live updates in Agent Dashboard and Bulk Ops

 ## 6. Design Guidelines & Next Steps
 - Create high-fidelity wireframes for each major page
 - Define style guide and component library
 - Prioritize incremental rollout: start with Timeline integration and Prompt UI revamp
 - Set up automated UI tests (Cypress or Capybara)
 - Schedule design review sessions and gather feedback

 ---
 _Generated on $(date +"%Y-%m-%d"). Replace date with actual implementation start date._