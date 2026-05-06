require "rails_helper"

RSpec.describe "Messages", type: :request do
  let(:room) { create(:room, name: "general") }

  describe "POST /rooms/:room_id/messages" do
    it "creates a message" do
      expect {
        post room_messages_path(room), params: { message: { author: "alice", body: "hello" } }
      }.to change(Message, :count).by(1)
    end

    it "redirects back to the room (HTML)" do
      post room_messages_path(room), params: { message: { author: "alice", body: "hello" } }
      expect(response).to redirect_to(room_path(room))
    end

    it "responds to a Turbo Stream request with a turbo-stream MIME type" do
      post room_messages_path(room),
           params: { message: { author: "alice", body: "hello" } },
           headers: { "Accept" => "text/vnd.turbo-stream.html" }
      expect(response).to have_http_status(:ok).or have_http_status(:created)
      expect(response.media_type).to eq("text/vnd.turbo-stream.html")
    end

    it "rejects invalid messages with 422" do
      post room_messages_path(room), params: { message: { author: "", body: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
        .or have_http_status(:unprocessable_content)
    end
  end
end
