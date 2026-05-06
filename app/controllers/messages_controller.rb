class MessagesController < ApplicationController
  # POST /rooms/:room_id/messages
  # Creates a message in the room. Should respond to:
  #   - HTML: redirect back to room
  #   - Turbo Stream: append the new message to #messages list AND clear form
  #
  # Implement to make spec/requests/messages_spec.rb pass.
  def create
    raise NotImplementedError, "Implement MessagesController#create"
  end
end
