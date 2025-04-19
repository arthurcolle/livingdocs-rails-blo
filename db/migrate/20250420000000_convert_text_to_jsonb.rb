class ConvertTextToJsonb < ActiveRecord::Migration[8.0]
  def up
    # Convert JSON-storing text fields to jsonb
    
    # For agents
    execute "ALTER TABLE agents ALTER COLUMN configuration DROP DEFAULT"
    execute "ALTER TABLE agents ALTER COLUMN configuration TYPE jsonb USING configuration::jsonb"
    execute "ALTER TABLE agents ALTER COLUMN configuration SET DEFAULT '{}'::jsonb"
    
    execute "ALTER TABLE agents ALTER COLUMN capabilities DROP DEFAULT"
    execute "ALTER TABLE agents ALTER COLUMN capabilities TYPE jsonb USING capabilities::jsonb"
    execute "ALTER TABLE agents ALTER COLUMN capabilities SET DEFAULT '{}'::jsonb"
    
    # For agent_tasks
    execute "ALTER TABLE agent_tasks ALTER COLUMN input DROP DEFAULT"
    execute "ALTER TABLE agent_tasks ALTER COLUMN input TYPE jsonb USING input::jsonb"
    execute "ALTER TABLE agent_tasks ALTER COLUMN input SET DEFAULT '{}'::jsonb"
    
    execute "ALTER TABLE agent_tasks ALTER COLUMN output DROP DEFAULT"
    execute "ALTER TABLE agent_tasks ALTER COLUMN output TYPE jsonb USING output::jsonb"
    execute "ALTER TABLE agent_tasks ALTER COLUMN output SET DEFAULT '{}'::jsonb"
    
    # For organizations
    execute "ALTER TABLE organizations ALTER COLUMN settings TYPE jsonb USING settings::jsonb"
    execute "ALTER TABLE organizations ALTER COLUMN provider_settings TYPE jsonb USING provider_settings::jsonb"
    
    # For teams
    execute "ALTER TABLE teams ALTER COLUMN settings TYPE jsonb USING settings::jsonb"
    
    # For llm_models
    execute "ALTER TABLE llm_models ALTER COLUMN capabilities TYPE jsonb USING capabilities::jsonb"
    execute "ALTER TABLE llm_models ALTER COLUMN settings TYPE jsonb USING settings::jsonb"
    
    # For metadata columns
    execute "ALTER TABLE timeline_events ALTER COLUMN metadata TYPE jsonb USING metadata::jsonb"
    execute "ALTER TABLE ledger_entries ALTER COLUMN metadata TYPE jsonb USING metadata::jsonb"
    execute "ALTER TABLE ledger_accounts ALTER COLUMN metadata TYPE jsonb USING metadata::jsonb"
    execute "ALTER TABLE api_usages ALTER COLUMN metadata TYPE jsonb USING metadata::jsonb"
    execute "ALTER TABLE activity_logs ALTER COLUMN metadata TYPE jsonb USING metadata::jsonb"
  end
  
  def down
    # Convert jsonb fields back to text
    
    # For agents
    execute "ALTER TABLE agents ALTER COLUMN configuration TYPE text USING configuration::text"
    execute "ALTER TABLE agents ALTER COLUMN configuration SET DEFAULT '{}'"
    
    execute "ALTER TABLE agents ALTER COLUMN capabilities TYPE text USING capabilities::text"
    execute "ALTER TABLE agents ALTER COLUMN capabilities SET DEFAULT '{}'"
    
    # For agent_tasks
    execute "ALTER TABLE agent_tasks ALTER COLUMN input TYPE text USING input::text"
    execute "ALTER TABLE agent_tasks ALTER COLUMN input SET DEFAULT '{}'"
    
    execute "ALTER TABLE agent_tasks ALTER COLUMN output TYPE text USING output::text"
    execute "ALTER TABLE agent_tasks ALTER COLUMN output SET DEFAULT '{}'"
    
    # For organizations
    execute "ALTER TABLE organizations ALTER COLUMN settings TYPE text USING settings::text"
    execute "ALTER TABLE organizations ALTER COLUMN provider_settings TYPE text USING provider_settings::text"
    
    # For teams
    execute "ALTER TABLE teams ALTER COLUMN settings TYPE text USING settings::text"
    
    # For llm_models
    execute "ALTER TABLE llm_models ALTER COLUMN capabilities TYPE text USING capabilities::text"
    execute "ALTER TABLE llm_models ALTER COLUMN settings TYPE text USING settings::text"
    
    # For metadata columns
    execute "ALTER TABLE timeline_events ALTER COLUMN metadata TYPE text USING metadata::text"
    execute "ALTER TABLE ledger_entries ALTER COLUMN metadata TYPE text USING metadata::text"
    execute "ALTER TABLE ledger_accounts ALTER COLUMN metadata TYPE text USING metadata::text"
    execute "ALTER TABLE api_usages ALTER COLUMN metadata TYPE text USING metadata::text"
    execute "ALTER TABLE activity_logs ALTER COLUMN metadata TYPE text USING metadata::text"
  end
end