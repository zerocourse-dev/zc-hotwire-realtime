class Message < ApplicationRecord
  belongs_to :room
  validates :author, :body, presence: true

  # IMPLEMENT: broadcast a Turbo Stream when a message is created.
  # Once you implement this, every connected browser viewing the same
  # room sees the new message appear automatically.
  #
  # Hint: `after_create_commit -> { broadcast_append_to room, target: "messages" }`
  # The Turbo Streams API in Rails 8 makes this a one-liner.
end
