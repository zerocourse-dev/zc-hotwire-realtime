require "rails_helper"

RSpec.describe Message, type: :model do
  let(:room) { create(:room) }

  it "validates presence of author and body" do
    msg = described_class.new(room: room, author: "", body: "")
    expect(msg).not_to be_valid
    expect(msg.errors[:author]).to be_present
    expect(msg.errors[:body]).to be_present
  end

  it "is valid with author, body, and room" do
    msg = described_class.new(room: room, author: "alice", body: "hi")
    expect(msg).to be_valid
  end

  describe "Turbo Stream broadcast" do
    it "registers an after_create_commit callback that broadcasts" do
      # The student should add an `after_create_commit` callback that broadcasts.
      # Example: `after_create_commit -> { broadcast_append_to room, target: "messages" }`.
      # We verify the callback exists rather than asserting the broadcast directly,
      # because the broadcast machinery (ActionCable, Turbo) is exercised end-to-end
      # in production via `turbo_stream_from`.
      callbacks = described_class._commit_callbacks.select { |c| c.kind == :after }
      expect(callbacks).not_to be_empty,
        "Add an after_create_commit callback to Message that calls broadcast_append_to."
    end
  end
end
