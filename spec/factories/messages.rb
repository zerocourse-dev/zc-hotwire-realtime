FactoryBot.define do
  factory :message do
    room
    author { "alice" }
    body { "hello world" }
  end
end
