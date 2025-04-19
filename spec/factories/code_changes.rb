FactoryBot.define do
  factory :code_change do
    path { "app/models/example.rb" }
    previous_content { "class Example\n  # Old content\nend" }
    new_content { "class Example\n  # New content\nend" }
    change_type { "update" }
    association :admin_user
  end
end