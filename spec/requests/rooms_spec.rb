require "rails_helper"

RSpec.describe "Rooms", type: :request do
  describe "GET /rooms" do
    it "renders the rooms index" do
      create(:room, name: "general")
      get rooms_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("general")
    end

    it "renders an empty list when no rooms exist" do
      get rooms_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /rooms/:id" do
    let(:room) { create(:room, name: "general") }

    it "renders the room with its messages" do
      create(:message, room: room, author: "alice", body: "hi")
      get room_path(room)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("alice")
      expect(response.body).to include("hi")
    end
  end

  describe "POST /rooms" do
    it "creates a room and redirects" do
      expect {
        post rooms_path, params: { room: { name: "new-room" } }
      }.to change(Room, :count).by(1)
      expect(response).to redirect_to(room_path(Room.last))
    end

    it "rejects duplicate room names" do
      create(:room, name: "taken")
      expect {
        post rooms_path, params: { room: { name: "taken" } }
      }.not_to change(Room, :count)
    end
  end
end
