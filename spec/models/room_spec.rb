require "rails_helper"

RSpec.describe Room, type: :model do
  it "validates name presence" do
    room = described_class.new(name: "")
    expect(room).not_to be_valid
  end

  it "validates name uniqueness" do
    create(:room, name: "general")
    dup = described_class.new(name: "general")
    expect(dup).not_to be_valid
  end

  it "destroys associated messages on delete" do
    room = create(:room)
    create(:message, room: room)
    expect { room.destroy }.to change(Message, :count).by(-1)
  end
end
