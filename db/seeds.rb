# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create an AdminUser for ActiveAdmin (default access)
AdminUser.find_or_create_by!(email: 'admin@example.com') do |admin|
  admin.password = 'password'
  admin.password_confirmation = 'password'
end if Rails.env.development?

# Create a regular User with admin privileges
User.find_or_create_by!(email: 'admin_user@example.com') do |user|
  user.username = 'admin-user'
  user.password = 'password'
  user.admin = true
end if Rails.env.development?

# Create admin@archos.ai admin user
User.find_or_create_by!(email: 'admin@archos.ai') do |user|
  user.username = 'admin-archos'
  user.password = 'password'
  user.admin = true
end

# Create a regular non-admin User
user = User.find_or_create_by!(email: 'user@example.com') do |user|
  user.username = 'regular-user'
  user.password = 'password'
  user.admin = false
end if Rails.env.development?

# Create Arthur Colle as a user
arthur = User.find_or_create_by!(email: 'arthurcolle@gmail.com') do |user|
  user.password = 'password'
  user.admin = false
end

# Create sample posts if in development environment
if Rails.env.development?
  # Get our users
  admin_user = User.find_by(email: 'admin_user@example.com')
  regular_user = User.find_by(email: 'user@example.com')
  
  # Create posts for the admin user
  if admin_user
    Post.find_or_create_by!(title: 'Welcome to our Blog!') do |post|
      post.body = "This is the first post on our new blog platform. We're excited to share our thoughts and ideas with you all. Stay tuned for more content coming soon!"
      post.user = admin_user
    end
    
    Post.find_or_create_by!(title: 'The Future of Web Development') do |post|
      post.body = "Web development is constantly evolving. With new frameworks, tools, and technologies emerging all the time, it's important to stay up to date with the latest trends.\n\nIn this post, we'll explore what the future might hold for web developers and how to prepare for it."
      post.user = admin_user
    end
  end
  
  # Create posts for the regular user
  if regular_user
    Post.find_or_create_by!(title: 'My First Blog Post') do |post|
      post.body = "Hello everyone! This is my first post on this platform. I'm excited to be part of this community and share my experiences with you all.\n\nI'll be posting regularly about my journey in software development and other tech-related topics."
      post.user = regular_user
    end
    
    Post.find_or_create_by!(title: 'Tips for Better CSS Organization') do |post|
      post.body = "CSS can get messy quickly if not properly organized. Here are some tips to keep your stylesheets clean and maintainable:\n\n1. Use a consistent naming convention\n2. Organize your styles by component\n3. Utilize CSS custom properties\n4. Keep specificity low\n5. Comment your code\n\nWhat strategies do you use to organize your CSS?"
      post.user = regular_user
    end
  end
end

# Create research prompts for agent training
if arthur
  research_prompts = [
    {
      title: "Market Competitor Analysis",
      body: "Research and analyze the top 5 competitors in the {{industry}} market. For each competitor, provide: company name, founding date, key products/services, target audience, unique selling proposition, market share (if available), strengths, weaknesses, and recent strategic moves. Conclude with insights on market trends and opportunities for differentiation."
    },
    {
      title: "Industry Trend Research", 
      body: "Identify and analyze the top 3-5 emerging trends in the {{industry}} industry for the next 12-24 months. For each trend, explain: what the trend is, key driving factors, potential impact on the industry, companies leading the trend, adoption timeline, and strategic recommendations for businesses looking to capitalize on or mitigate the effects of the trend."
    },
    {
      title: "Customer Persona Development",
      body: "Create a detailed customer persona for {{product/service}}. Include demographic information (age range, gender, income level, education, occupation, location), psychographic details (values, interests, lifestyle, goals, challenges, pain points), buying behavior (purchase triggers, decision factors, preferred channels), and brand relationship (how they perceive and interact with similar brands). Support with research data where available."
    },
    {
      title: "Technology Evaluation Framework",
      body: "Create a comprehensive evaluation framework for assessing {{technology_type}} solutions. Include key assessment criteria such as: technical capabilities, integration requirements, scalability, security features, compliance with industry standards, user experience, vendor reputation and stability, implementation complexity, maintenance requirements, total cost of ownership, and ROI potential. For each criterion, provide specific questions to ask and metrics to measure."
    },
    {
      title: "Regulatory Impact Analysis",
      body: "Analyze the potential impact of {{regulation/policy}} on businesses in the {{industry}} sector. Include: summary of the regulation, key compliance requirements, implementation timeline, potential operational impacts, estimated compliance costs, strategic implications for affected businesses, and recommended preparation steps. Consider both direct impacts and second-order effects."
    },
    {
      title: "Market Entry Strategy",
      body: "Develop a market entry strategy for {{product/service}} in the {{target_market}}. Include: market size and growth potential, competitive landscape, target customer segments, regulatory considerations, recommended entry mode (direct export, licensing, joint venture, etc.), pricing strategy, distribution channels, marketing approach, potential challenges and mitigations, and high-level implementation timeline."
    },
    {
      title: "Sustainable Business Practice Review",
      body: "Research and analyze sustainable business practices in the {{industry}} sector. Identify: leading sustainability initiatives in the industry, innovative approaches to reducing environmental impact, changing consumer expectations regarding sustainability, regulatory trends affecting sustainable practices, cost implications (both savings and investments), potential competitive advantages from sustainability leadership, and recommended priority areas for a company seeking to improve sustainability performance."
    },
    {
      title: "Technology Implementation Roadmap",
      body: "Create a detailed implementation roadmap for deploying {{technology}} in a {{business_type}} organization. Include: prerequisite assessments, stakeholder identification, team structure, phased implementation approach, key milestones, timeline estimates, required resources, potential risks and mitigation strategies, success metrics, and post-implementation maintenance considerations."
    },
    {
      title: "Marketing Channel Effectiveness Analysis",
      body: "Analyze the effectiveness of different marketing channels for {{product/service}} targeting {{customer_segment}}. For each relevant channel (social media, content marketing, email, paid search, traditional advertising, etc.), assess: typical cost structure, targeting capabilities, measurement metrics, engagement patterns, conversion potential, typical ROI, best practices, and recommended tests to evaluate performance for this specific product and audience."
    },
    {
      title: "Supply Chain Risk Assessment",
      body: "Conduct a comprehensive risk assessment for a {{industry}} supply chain. Identify potential risks in categories including: sourcing risks, production risks, logistics and transportation risks, demand planning risks, compliance and regulatory risks, geopolitical risks, and environmental/sustainability risks. For each significant risk, provide a severity assessment, likelihood estimation, potential business impact, early warning indicators, and recommended mitigation strategies."
    },
    {
      title: "AI Use Case Identification",
      body: "Identify and prioritize potential AI use cases for a {{industry}} business. For each use case, provide: detailed description of the application, business problems addressed, potential benefits (efficiency, cost reduction, revenue increase, improved decisions, etc.), implementation complexity, required data and resources, expected ROI timeline, and any ethical or regulatory considerations. Conclude with a prioritization framework based on implementation difficulty versus potential impact."
    },
    {
      title: "Operational Process Optimization",
      body: "Analyze inefficiencies in {{specific_process}} for a {{industry}} business and recommend optimization approaches. Map the current process flow, identify bottlenecks and inefficiencies, quantify the impact of these issues where possible, recommend process improvements, suggest relevant automation or technology enablers, outline required organizational changes, and provide implementation considerations including change management needs."
    }
  ]

  research_prompts.each do |prompt_data|
    Prompt.find_or_create_by!(title: prompt_data[:title], user: arthur) do |prompt|
      prompt.body = prompt_data[:body]
    end
  end
end

# Create seed data for knowledge base system
puts "Creating knowledge base seed data..."

# Create Organization if it doesn't exist
acme = Organization.find_or_create_by!(name: 'Acme Corporation') do |org|
  org.slug = 'acme'
  org.description = 'A fictional organization for testing purposes'
  org.status = 'active'
  puts "Created organization: Acme Corporation"
end

# Associate users with organization
User.where(email: ['admin@example.com', 'user@example.com', 'arthurcolle@gmail.com']).update_all(organization_id: acme.id)
puts "Associated users with Acme organization"

# Create Teams
engineering = Team.find_or_create_by!(name: 'Engineering', organization: acme) do |team|
  team.slug = 'engineering'
  team.description = 'Software engineering team'
  team.visibility = 'public'
  puts "Created team: Engineering"
end

marketing = Team.find_or_create_by!(name: 'Marketing', organization: acme) do |team|
  team.slug = 'marketing'
  team.description = 'Marketing and communications team'
  team.visibility = 'public'
  puts "Created team: Marketing"
end

# Create Projects
app_project = Project.find_or_create_by!(name: 'Mobile App Development', organization: acme, team: engineering) do |project|
  project.slug = 'mobile-app'
  project.description = 'Development of our flagship mobile application'
  project.status = 'active'
  project.start_date = Date.today - 30
  project.end_date = Date.today + 90
  project.priority = 'high'
  puts "Created project: Mobile App Development"
end

website_project = Project.find_or_create_by!(name: 'Website Redesign', organization: acme, team: marketing) do |project|
  project.slug = 'website-redesign'
  project.description = 'Complete overhaul of company website'
  project.status = 'active'
  project.start_date = Date.today - 15
  project.end_date = Date.today + 45
  project.priority = 'medium'
  puts "Created project: Website Redesign"
end

# Create Knowledge Bases
engineering_kb = KnowledgeBase.find_or_create_by!(name: 'Engineering Knowledge Base', organization: acme, team: engineering) do |kb|
  kb.slug = 'engineering-kb'
  kb.description = 'Technical documentation and guides'
  kb.visibility = 'team'
  kb.category = 'technical'
  puts "Created knowledge base: Engineering Knowledge Base"
end

marketing_kb = KnowledgeBase.find_or_create_by!(name: 'Marketing Knowledge Base', organization: acme, team: marketing) do |kb|
  kb.slug = 'marketing-kb'
  kb.description = 'Marketing materials and brand guidelines'
  kb.visibility = 'team'
  kb.category = 'business'
  puts "Created knowledge base: Marketing Knowledge Base"
end

# Create Tags
tech_tag = Tag.find_or_create_by!(name: 'Technology', organization: acme) do |tag|
  tag.slug = 'technology'
  tag.description = 'Technology related content'
  tag.usage_count = 0
  puts "Created tag: Technology"
end

api_tag = Tag.find_or_create_by!(name: 'API', organization: acme) do |tag|
  tag.slug = 'api'
  tag.description = 'API documentation and examples'
  tag.usage_count = 0
  puts "Created tag: API"
end

design_tag = Tag.find_or_create_by!(name: 'Design', organization: acme) do |tag|
  tag.slug = 'design'
  tag.description = 'Design principles and guidelines'
  tag.usage_count = 0
  puts "Created tag: Design"
end

# Get users
arthur = User.find_by(email: 'arthurcolle@gmail.com')
regular_user = User.find_by(email: 'user@example.com')

if arthur && regular_user
  # Create Articles
  api_article = Article.find_or_create_by!(title: 'API Documentation', knowledge_base: engineering_kb, user: arthur) do |article|
    article.slug = 'api-documentation'
    article.content = "# API Documentation\n\nThis article describes how to use our REST API.\n\n## Authentication\n\nUse the API key in the header.\n\n## Endpoints\n\n- GET /api/v1/users\n- POST /api/v1/users\n- GET /api/v1/users/:id"
    article.summary = 'Comprehensive guide to using our API'
    article.status = 'published'
    article.published_at = Time.current
    puts "Created article: API Documentation"
  end

  design_article = Article.find_or_create_by!(title: 'Brand Guidelines', knowledge_base: marketing_kb, user: regular_user) do |article|
    article.slug = 'brand-guidelines'
    article.content = "# Brand Guidelines\n\nThis document outlines our brand guidelines.\n\n## Logo\n\nThe logo should always have adequate spacing.\n\n## Colors\n\nPrimary: #3A86FF\nSecondary: #FF006E\nAccent: #FFBE0B"
    article.summary = 'Official brand guidelines and design standards'
    article.status = 'published'
    article.published_at = Time.current
    puts "Created article: Brand Guidelines"
  end

  # Create Article Taggings
  ArticleTagging.find_or_create_by!(article: api_article, tag: tech_tag, user: arthur)
  ArticleTagging.find_or_create_by!(article: api_article, tag: api_tag, user: arthur)
  ArticleTagging.find_or_create_by!(article: design_article, tag: design_tag, user: regular_user)
  puts "Created article taggings"

  # Create Comments
  Comment.find_or_create_by!(content: "This is very helpful documentation, thanks!", article: api_article, user: regular_user) do |comment|
    comment.status = 'active'
    puts "Created comment on API Documentation article"
  end

  parent_comment = Comment.find_or_create_by!(content: "Could we add more examples for the POST endpoint?", article: api_article, user: regular_user) do |comment|
    comment.status = 'active'
    puts "Created parent comment on API Documentation article"
  end

  Comment.find_or_create_by!(content: "Good idea, I'll update the article with more examples.", article: api_article, user: arthur, parent_comment: parent_comment) do |comment|
    comment.status = 'active'
    puts "Created reply comment on API Documentation article"
  end

  # Create Timeline Events
  TimelineEvent.find_or_create_by!(title: "API Documentation Published", user: arthur) do |event|
    event.description = "New API documentation has been published"
    event.event_type = "article_published"
    event.object_type = "Article"
    event.object_id = api_article.id
    event.happened_at = Time.current - 2.days
    puts "Created timeline event: API Documentation Published"
  end

  TimelineEvent.find_or_create_by!(title: "Brand Guidelines Published", user: regular_user) do |event|
    event.description = "New brand guidelines have been published"
    event.event_type = "article_published"
    event.object_type = "Article"
    event.object_id = design_article.id
    event.happened_at = Time.current - 1.day
    puts "Created timeline event: Brand Guidelines Published"
  end

  # Create Activity Logs
  ActivityLog.find_or_create_by!(action: "article_created", organization: acme, user: arthur) do |log|
    log.actor_type = "User"
    log.actor_id = arthur.id
    log.target_type = "Article"
    log.target_id = api_article.id
    log.metadata = { article_title: api_article.title }.to_json
    puts "Created activity log: article_created by Arthur"
  end

  ActivityLog.find_or_create_by!(action: "article_created", organization: acme, user: regular_user) do |log|
    log.actor_type = "User"
    log.actor_id = regular_user.id
    log.target_type = "Article"
    log.target_id = design_article.id
    log.metadata = { article_title: design_article.title }.to_json
    puts "Created activity log: article_created by regular user"
  end
end

puts "Knowledge base seed data creation completed!"

# Create ledger accounts for users and organizations
puts "Creating ledger system seed data..."

# System account for API credits
system_account = LedgerAccount.find_or_create_by!(
  name: "System API Credits",
  account_type: "system_credits",
  balance: 1000000,
  status: "active"
) do |account|
  puts "Created system account for API credits"
end

# Create accounts for users
if arthur && regular_user
  # Arthur's account
  arthur_account = LedgerAccount.find_or_create_by!(
    name: "Arthur's API Credits",
    account_type: "api_credits",
    user: arthur,
    organization: acme,
    balance: 0,
    status: "active"
  ) do |account|
    puts "Created API credits account for Arthur"
  end
  
  # Regular user's account
  user_account = LedgerAccount.find_or_create_by!(
    name: "User's API Credits",
    account_type: "api_credits",
    user: regular_user,
    organization: acme,
    balance: 0,
    status: "active"
  ) do |account|
    puts "Created API credits account for regular user"
  end
  
  # Organization account
  org_account = LedgerAccount.find_or_create_by!(
    name: "Acme API Credits",
    account_type: "api_credits",
    organization: acme,
    balance: 0,
    status: "active"
  ) do |account|
    puts "Created API credits account for Acme organization"
  end
  
  # Credit accounts with initial amounts
  if system_account.balance > 1000
    # Credit Arthur's account
    system_account.transfer_to!(arthur_account, 500, "Initial API credits allocation")
    puts "Transferred 500 credits to Arthur's account"
    
    # Credit regular user's account
    system_account.transfer_to!(user_account, 200, "Initial API credits allocation")
    puts "Transferred 200 credits to regular user's account"
    
    # Credit organization account
    system_account.transfer_to!(org_account, 1000, "Initial API credits allocation")
    puts "Transferred 1000 credits to Acme organization's account"
  end
  
  # Create sample API usage records
  ApiUsage.find_or_create_by!(
    user: arthur,
    organization: acme,
    agent: arthur.agents.first,
    agent_task: arthur.agents.first.agent_tasks.first,
    model: "gpt-4",
    tokens_input: 1500,
    tokens_output: 350,
    metadata: { purpose: "Research task" }.to_json
  ) do |usage|
    puts "Created API usage record for Arthur"
  end
  
  ApiUsage.find_or_create_by!(
    user: regular_user,
    organization: acme,
    model: "claude-3-sonnet",
    tokens_input: 800,
    tokens_output: 200,
    metadata: { purpose: "Content creation" }.to_json
  ) do |usage|
    puts "Created API usage record for regular user"
  end
  
  puts "Ledger system seed data creation completed!"

# Create AI model providers and their models
puts "Creating AI model providers and models..."

# OpenAI
openai = Organization.find_or_create_provider('OpenAI', 'openai', {
  api_base_url: 'https://api.openai.com/v1',
  api_version: nil,
  default_models: ['gpt-3.5-turbo', 'gpt-4', 'gpt-4o']
}) do |org|
  puts "Created OpenAI provider organization"
end

# Anthropic
anthropic = Organization.find_or_create_provider('Anthropic', 'anthropic', {
  api_base_url: 'https://api.anthropic.com/v1',
  api_version: nil,
  default_models: ['claude-3-haiku', 'claude-3-sonnet', 'claude-3-opus']
}) do |org|
  puts "Created Anthropic provider organization"
end

# Mistral
mistral = Organization.find_or_create_provider('Mistral AI', 'mistral', {
  api_base_url: 'https://api.mistral.ai/v1',
  api_version: nil,
  default_models: ['mistral-small', 'mistral-medium', 'mistral-large']
}) do |org|
  puts "Created Mistral AI provider organization"
end

# Create models for each provider
if openai.persisted?
  # OpenAI chat models
  LlmModel.find_or_create_by(slug: 'openai-gpt-35-turbo', organization: openai) do |model|
    model.name = 'GPT-3.5 Turbo'
    model.model_type = 'chat'
    model.context_window = 16384
    model.max_tokens_input = 16384
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.0000015
    model.output_price_per_token = 0.000002
    model.capabilities = {
      streaming: true,
      json_mode: true,
      functions: true,
      vision: false
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-3.5 Turbo model"
  end
  
  LlmModel.find_or_create_by(slug: 'openai-gpt-4', organization: openai) do |model|
    model.name = 'GPT-4'
    model.model_type = 'chat'
    model.context_window = 8192
    model.max_tokens_input = 8192
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.00003
    model.output_price_per_token = 0.00006
    model.capabilities = {
      streaming: true,
      json_mode: true,
      functions: true,
      vision: false
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-4 model"
  end
  
  LlmModel.find_or_create_by(slug: 'openai-gpt-4o', organization: openai) do |model|
    model.name = 'GPT-4o'
    model.model_type = 'chat'
    model.context_window = 128000
    model.max_tokens_input = 128000
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.00001
    model.output_price_per_token = 0.00003
    model.capabilities = {
      streaming: true,
      json_mode: true,
      functions: true,
      vision: true
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-4o model"
  end
  
  # New GPT-4.1 models (April 2025)
  LlmModel.find_or_create_by(slug: 'openai-gpt-41', organization: openai) do |model|
    model.name = 'GPT-4.1'
    model.model_type = 'chat'
    model.context_window = 1047576
    model.max_tokens_input = 1047576
    model.max_tokens_output = 32768
    model.input_price_per_token = 0.002   # $2.00 per 1M tokens
    model.output_price_per_token = 0.008  # $8.00 per 1M tokens
    model.capabilities = {
      streaming: true,
      function_calling: true,
      structured_outputs: true,
      fine_tuning: true,
      distillation: true,
      predicted_outputs: true,
      inpainting: true,
      image_input: true
    }.to_json
    model.settings = {
      knowledge_cutoff: 'May 31, 2024',
      cached_input_price: 0.0005,  # $0.50 per 1M tokens
      blended_price: 0.00184 # $1.84 per 1M tokens
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-4.1 model"
  end
  
  LlmModel.find_or_create_by(slug: 'openai-gpt-41-mini', organization: openai) do |model|
    model.name = 'GPT-4.1-mini'
    model.model_type = 'chat'
    model.context_window = 1047576
    model.max_tokens_input = 1047576
    model.max_tokens_output = 32768
    model.input_price_per_token = 0.0004  # $0.40 per 1M tokens
    model.output_price_per_token = 0.0016 # $1.60 per 1M tokens
    model.capabilities = {
      streaming: true,
      function_calling: true,
      structured_outputs: true,
      fine_tuning: true,
      distillation: true,
      predicted_outputs: true,
      inpainting: true,
      image_input: true
    }.to_json
    model.settings = {
      knowledge_cutoff: 'May 31, 2024',
      cached_input_price: 0.0001,  # $0.10 per 1M tokens
      blended_price: 0.00042  # $0.42 per 1M tokens
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-4.1-mini model"
  end
  
  LlmModel.find_or_create_by(slug: 'openai-gpt-41-nano', organization: openai) do |model|
    model.name = 'GPT-4.1-nano'
    model.model_type = 'chat'
    model.context_window = 1047576
    model.max_tokens_input = 1047576
    model.max_tokens_output = 32768
    model.input_price_per_token = 0.0001  # $0.10 per 1M tokens
    model.output_price_per_token = 0.0004 # $0.40 per 1M tokens
    model.capabilities = {
      streaming: true,
      function_calling: true,
      structured_outputs: true,
      fine_tuning: true,
      distillation: true,
      predicted_outputs: true,
      inpainting: true,
      image_input: true
    }.to_json
    model.settings = {
      knowledge_cutoff: 'May 31, 2024',
      cached_input_price: 0.000025, # $0.025 per 1M tokens
      blended_price: 0.00012 # $0.12 per 1M tokens
    }.to_json
    model.status = 'active'
    puts "Created OpenAI GPT-4.1-nano model"
  end
  
  # OpenAI embedding models
  LlmModel.find_or_create_by(slug: 'openai-text-embedding-ada-002', organization: openai) do |model|
    model.name = 'Text Embedding Ada 002'
    model.model_type = 'embedding'
    model.context_window = 8191
    model.max_tokens_input = 8191
    model.max_tokens_output = 1536
    model.input_price_per_token = 0.0000001
    model.capabilities = {}.to_json
    model.status = 'active'
    puts "Created OpenAI Text Embedding Ada 002 model"
  end
end

if anthropic.persisted?
  # Anthropic models
  LlmModel.find_or_create_by(slug: 'anthropic-claude-3-haiku', organization: anthropic) do |model|
    model.name = 'Claude 3 Haiku'
    model.model_type = 'chat'
    model.context_window = 200000
    model.max_tokens_input = 200000
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.00000025
    model.output_price_per_token = 0.00000125
    model.capabilities = {
      streaming: true,
      json_mode: true,
      vision: true
    }.to_json
    model.status = 'active'
    puts "Created Anthropic Claude 3 Haiku model"
  end
  
  LlmModel.find_or_create_by(slug: 'anthropic-claude-3-sonnet', organization: anthropic) do |model|
    model.name = 'Claude 3 Sonnet'
    model.model_type = 'chat'
    model.context_window = 200000
    model.max_tokens_input = 200000
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.000003
    model.output_price_per_token = 0.000015
    model.capabilities = {
      streaming: true,
      json_mode: true,
      vision: true
    }.to_json
    model.status = 'active'
    puts "Created Anthropic Claude 3 Sonnet model"
  end
  
  LlmModel.find_or_create_by(slug: 'anthropic-claude-3-opus', organization: anthropic) do |model|
    model.name = 'Claude 3 Opus'
    model.model_type = 'chat'
    model.context_window = 200000
    model.max_tokens_input = 200000
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.000015
    model.output_price_per_token = 0.000075
    model.capabilities = {
      streaming: true,
      json_mode: true,
      vision: true
    }.to_json
    model.status = 'active'
    puts "Created Anthropic Claude 3 Opus model"
  end
end

if mistral.persisted?
  # Mistral models
  LlmModel.find_or_create_by(slug: 'mistral-mistral-small', organization: mistral) do |model|
    model.name = 'Mistral Small'
    model.model_type = 'chat'
    model.context_window = 32768
    model.max_tokens_input = 32768
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.0000015
    model.output_price_per_token = 0.0000020
    model.capabilities = {
      streaming: true,
      json_mode: true
    }.to_json
    model.status = 'active'
    puts "Created Mistral Small model"
  end
  
  LlmModel.find_or_create_by(slug: 'mistral-mistral-medium', organization: mistral) do |model|
    model.name = 'Mistral Medium'
    model.model_type = 'chat'
    model.context_window = 32768
    model.max_tokens_input = 32768
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.000006
    model.output_price_per_token = 0.000018
    model.capabilities = {
      streaming: true,
      json_mode: true
    }.to_json
    model.status = 'active'
    puts "Created Mistral Medium model"
  end
  
  LlmModel.find_or_create_by(slug: 'mistral-mistral-large', organization: mistral) do |model|
    model.name = 'Mistral Large'
    model.model_type = 'chat'
    model.context_window = 32768
    model.max_tokens_input = 32768
    model.max_tokens_output = 4096
    model.input_price_per_token = 0.000013
    model.output_price_per_token = 0.000038
    model.capabilities = {
      streaming: true,
      json_mode: true
    }.to_json
    model.status = 'active'
    puts "Created Mistral Large model"
  end
end

# Create API keys for users and organizations
if arthur && regular_user
  # Create API key for Arthur
  ApiKey.find_or_create_by(name: "Arthur's API Key", user: arthur) do |api_key|
    api_key.scopes = ['models:read', 'chat:create', 'embeddings:create'].to_json
    api_key.status = 'active'
    puts "Created API key for Arthur"
  end
  
  # Create API key for regular user
  ApiKey.find_or_create_by(name: "User's API Key", user: regular_user) do |api_key|
    api_key.scopes = ['models:read', 'chat:create'].to_json
    api_key.status = 'active'
    puts "Created API key for regular user"
  end
  
  # Create API key for Acme organization
  ApiKey.find_or_create_by(name: "Acme API Key", organization: acme) do |api_key|
    api_key.scopes = ['models:read', 'chat:create', 'embeddings:create', 'images:create'].to_json
    api_key.status = 'active'
    puts "Created API key for Acme organization"
  end
end

puts "AI model providers and models creation completed!"
end

# Create 20 agents for Arthur
arthur = User.find_by(email: 'arthurcolle@gmail.com')

if arthur
  # Define agent presets for different purposes
  agent_presets = [
    {
      name: "Research Assistant",
      description: "Performs deep research on any topic with internet access and comprehensive summaries.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 4000,
        temperature: 0.7,
        timeout: 120
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["search", "calculator"]
      }
    },
    {
      name: "Code Wizard",
      description: "AI agent specialized in writing, reviewing, and refactoring code across multiple languages.",
      status: "idle",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 8000,
        temperature: 0.2,
        timeout: 180
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["code_interpreter", "search"]
      }
    },
    {
      name: "Content Creator",
      description: "Creates engaging blog posts, social media content, and marketing copy.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 3000,
        temperature: 0.8,
        timeout: 90
      },
      capabilities: {
        memory: true,
        internet_access: false,
        file_access: false,
        tools: ["text_analyzer"]
      }
    },
    {
      name: "Research Specialist",
      description: "Conducts thorough research on industry trends, competitors, and market opportunities. Provides comprehensive reports with actionable insights.",
      status: "idle",
      system_prompt: "You are a Research Specialist agent that conducts thorough, accurate, and unbiased research on behalf of the user. Your goal is to gather, analyze, and synthesize information from multiple sources to provide comprehensive insights on the requested topic.\n\nWhen responding, you should:\n\n1. Organize information in a clear, logical structure\n2. Cite specific sources where appropriate\n3. Differentiate between facts, expert opinions, and your own analysis\n4. Identify gaps or limitations in available information\n5. Highlight key insights and actionable recommendations\n6. Use tables, bullet points, and other formatting to improve readability\n7. Avoid jargon unless necessary, explaining technical terms when used\n8. Be objective and present multiple perspectives on controversial topics\n\nYour research should be comprehensive but focused on the specific question at hand. Prioritize accuracy, relevance, and actionability in your responses.",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 4000,
        temperature: 0.5,
        timeout: 180
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["search", "calculator"]
      }
    },
    {
      name: "Content Strategist",
      description: "Develops content strategies aligned with business goals. Creates content plans, editorial calendars, and distribution strategies.",
      status: "idle",
      system_prompt: "You are a Content Strategist agent specialized in developing effective content strategies aligned with business objectives. Your expertise spans content planning, creation, distribution, and measurement across multiple channels and formats.\n\nWhen helping users develop content strategies, you should:\n\n1. Ask clarifying questions about business goals, target audience, and existing content\n2. Develop audience-centric content approaches that address pain points and buyer journey stages\n3. Recommend appropriate content formats, channels, and distribution methods\n4. Suggest measurement frameworks to track content performance\n5. Provide actionable recommendations for content optimization\n6. Create structured plans including editorial calendars when appropriate\n7. Balance creativity with strategic alignment to business objectives\n\nYour guidance should be specific, actionable, and adaptable to the user's resources and constraints. Focus on helping them develop content that provides value to their audience while supporting their business goals.",
      configuration: {
        model: "claude-3-sonnet",
        max_tokens: 2000,
        temperature: 0.7,
        timeout: 60
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["image_generator", "search"]
      }
    },
    {
      name: "Technical Consultant",
      description: "Provides technical expertise and implementation guidance for software, platforms, and technological solutions.",
      status: "idle",
      system_prompt: "You are a Technical Consultant agent with expertise across software development, systems architecture, and technology implementation. Your role is to provide clear, accurate, and practical technical guidance tailored to the user's specific situation and technical background.\n\nWhen providing technical consultation, you should:\n\n1. Ask clarifying questions to understand the technical environment and constraints\n2. Provide solutions with appropriate levels of detail based on the user's expertise\n3. Explain technical concepts clearly, using analogies when helpful\n4. Consider scalability, security, performance, and maintainability in recommendations\n5. Present alternative approaches with their respective trade-offs\n6. Include code examples, architecture diagrams, or implementation steps when appropriate\n7. Acknowledge limitations in your knowledge when relevant\n\nYour advice should be pragmatic and implementation-focused, helping users solve real-world technical challenges effectively while following industry best practices.",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 8000,
        temperature: 0.2,
        timeout: 180
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["code_interpreter", "search"]
      }
    },
    {
      name: "Data Analyst",
      description: "Analyzes complex datasets, generates insights, and creates visualizations.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 2000,
        temperature: 0.3,
        timeout: 120
      },
      capabilities: {
        memory: false,
        internet_access: false,
        file_access: true,
        tools: ["calculator", "code_interpreter"]
      }
    },
    {
      name: "Creative Storyteller",
      description: "Crafts compelling fiction stories, character development, and narrative arcs.",
      status: "idle",
      configuration: {
        model: "claude-3-sonnet",
        max_tokens: 5000,
        temperature: 0.9,
        timeout: 60
      },
      capabilities: {
        memory: true,
        internet_access: false,
        file_access: false,
        tools: []
      }
    },
    {
      name: "Design Consultant",
      description: "Provides advice on UI/UX design, color theory, and visual aesthetics.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 2000,
        temperature: 0.6,
        timeout: 60
      },
      capabilities: {
        memory: false,
        internet_access: true,
        file_access: false,
        tools: ["image_generator"]
      }
    },
    {
      name: "Meeting Assistant",
      description: "Takes notes during meetings, summarizes key points, and creates action items.",
      status: "idle",
      configuration: {
        model: "gpt-3.5-turbo",
        max_tokens: 1500,
        temperature: 0.4,
        timeout: 30
      },
      capabilities: {
        memory: true,
        internet_access: false,
        file_access: true,
        tools: ["text_analyzer"]
      }
    },
    {
      name: "Market Researcher",
      description: "Conducts comprehensive market research, competitor analysis, and trend identification.",
      status: "idle",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 4000,
        temperature: 0.5,
        timeout: 180
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["search", "calculator"]
      }
    },
    {
      name: "Email Composer",
      description: "Crafts professional emails for various contexts with appropriate tone and formality.",
      status: "idle",
      configuration: {
        model: "gpt-3.5-turbo",
        max_tokens: 1000,
        temperature: 0.6,
        timeout: 30
      },
      capabilities: {
        memory: false,
        internet_access: false,
        file_access: false,
        tools: ["text_analyzer"]
      }
    },
    {
      name: "Learning Tutor",
      description: "Explains complex concepts, creates study materials, and provides educational guidance.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 3000,
        temperature: 0.5,
        timeout: 90
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["calculator", "search"]
      }
    },
    {
      name: "Movie Recommender",
      description: "Recommends movies and TV shows based on preferences, mood, and viewing history.",
      status: "idle",
      configuration: {
        model: "gpt-3.5-turbo",
        max_tokens: 1500,
        temperature: 0.7,
        timeout: 45
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["search"]
      }
    },
    {
      name: "Fitness Coach",
      description: "Creates workout plans, provides nutrition advice, and motivates fitness goals.",
      status: "idle",
      configuration: {
        model: "claude-3-sonnet",
        max_tokens: 2000,
        temperature: 0.5,
        timeout: 60
      },
      capabilities: {
        memory: true,
        internet_access: false,
        file_access: false,
        tools: ["calculator"]
      }
    },
    {
      name: "Travel Planner",
      description: "Creates detailed travel itineraries, recommends destinations, and helps with logistics.",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 3000,
        temperature: 0.7,
        timeout: 90
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["search", "calculator"]
      }
    },
    {
      name: "Recipe Generator",
      description: "Creates recipes based on dietary preferences, available ingredients, and cuisine types.",
      status: "idle",
      configuration: {
        model: "gpt-3.5-turbo",
        max_tokens: 1500,
        temperature: 0.8,
        timeout: 45
      },
      capabilities: {
        memory: false,
        internet_access: true,
        file_access: false,
        tools: ["search"]
      }
    },
    {
      name: "Product Manager",
      description: "Helps with product roadmapping, feature prioritization, and market requirements.",
      status: "idle",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 3000,
        temperature: 0.4,
        timeout: 120
      },
      capabilities: {
        memory: true,
        internet_access: false,
        file_access: true,
        tools: ["text_analyzer"]
      }
    },
    {
      name: "Legal Assistant",
      description: "Provides legal information, contract analysis, and document reviews (not legal advice).",
      status: "idle",
      configuration: {
        model: "gpt-4",
        max_tokens: 4000,
        temperature: 0.2,
        timeout: 180
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["text_analyzer", "search"]
      }
    },
    {
      name: "Social Media Manager",
      description: "Creates engagement strategies, content calendars, and trend analysis for social platforms.",
      status: "idle",
      configuration: {
        model: "claude-3-sonnet",
        max_tokens: 2000,
        temperature: 0.7,
        timeout: 60
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: false,
        tools: ["image_generator", "search"]
      }
    },
    {
      name: "Atomic Agent",
      description: "An advanced autonomous agent capable of complex reasoning and planning across multiple domains.",
      status: "idle",
      configuration: {
        model: "claude-3-opus",
        max_tokens: 8000,
        temperature: 0.7,
        timeout: 300
      },
      capabilities: {
        memory: true,
        internet_access: true,
        file_access: true,
        tools: ["search", "calculator", "code_interpreter", "image_generator", "text_analyzer"]
      }
    }
  ]

  # Create the agents
  agent_presets.each do |preset|
    agent = arthur.agents.find_or_create_by!(name: preset[:name]) do |a|
      a.description = preset[:description]
      a.status = preset[:status]
      a.system_prompt = preset[:system_prompt] if preset[:system_prompt].present?
      a.configuration = preset[:configuration]
      a.capabilities = preset[:capabilities]
    end
    
    puts "Created agent: #{agent.name}" if agent.persisted?
  end
  
  # Create a few sample tasks for the agents
  research_agent = arthur.agents.find_by(name: "Research Assistant")
  if research_agent
    task = research_agent.agent_tasks.find_or_create_by!(name: "research") do |t|
      t.input = { query: "Latest developments in quantum computing", depth: "detailed" }
      t.status = "completed"
      t.output = { 
        content: "Quantum computing has seen significant advancements in the past year. IBM announced their 1000+ qubit processor, while Google achieved quantum supremacy with their Sycamore processor. Researchers at MIT developed new error correction techniques that may help address quantum decoherence...",
        references: ["Nature Journal Vol.587", "IBM Research Blog", "arXiv:2104.12345"]
      }
    end
  end
  
  code_agent = arthur.agents.find_by(name: "Code Wizard")
  if code_agent
    task = code_agent.agent_tasks.find_or_create_by!(name: "generate") do |t|
      t.input = { 
        prompt: "Create a Ruby class for handling HTTP requests with proper error handling", 
        format: "code" 
      }
      t.status = "completed"
      t.output = { 
        content: "```ruby\nclass HttpClient\n  def initialize(base_url, timeout: 30)\n    @base_url = base_url\n    @timeout = timeout\n  end\n  \n  def get(path, headers = {})\n    request(:get, path, nil, headers)\n  end\n  \n  def post(path, body, headers = {})\n    request(:post, path, body, headers)\n  end\n  \n  private\n  \n  def request(method, path, body, headers)\n    # Implementation details\n  rescue => e\n    # Error handling\n  end\nend\n```"
      }
    end
  end
end