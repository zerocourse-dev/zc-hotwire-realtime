# Hotwire Realtime — Chat Rooms

A ZeroCourse project for the **Ruby on Rails Mastery** path, Module 8: Modern Rails — Hotwire, Turbo & the Frontend Story.

Build a real-time chat-room feature using pure Hotwire (Turbo Streams over ActionCable). No React, no Vue, no Stimulus beyond what ships with Rails. Demonstrates Turbo Frames, Turbo Streams broadcasts, and the Rails 8 conventions that make real-time UIs a one-liner.

## What You'll Build

- **Rooms index** at `/` listing all rooms + form to create new ones
- **Room show page** at `/rooms/:id` rendering existing messages + form to post new ones
- **Posting a message** appends it to the messages list — for the poster (Turbo Stream response) AND for every other connected browser viewing the same room (ActionCable broadcast triggered by `after_create_commit`)

The result: open two browser tabs to the same room. Type a message in one. Watch it appear in the other, instantly. Pure Rails, no JS framework.

## What's in the skeleton

```
app/
├── models/
│   ├── room.rb         (validations done; no broadcast yet)
│   └── message.rb      (validations done; broadcast callback to add)
├── controllers/
│   ├── rooms_controller.rb     (skeleton — index/show/create)
│   └── messages_controller.rb  (skeleton — create with HTML/Turbo Stream formats)
└── views/
    ├── rooms/{index,show}.html.erb  (provided — render existing skeleton state)
    └── messages/{_message,_form}.html.erb, create.turbo_stream.erb  (provided)

spec/
├── models/{room,message}_spec.rb       (validations + broadcast callback check)
├── requests/rooms_spec.rb              (index/show/create endpoints)
└── requests/messages_spec.rb           (create — HTML + turbo-stream MIME types)
```

15 specs total. Views are pre-built so you focus on controllers and broadcasts.

## Getting Started

1. `bundle install`
2. `bundle exec rails db:create db:migrate`
3. `bundle exec rspec` — every test fails initially
4. Implement in this order:
   1. `app/controllers/rooms_controller.rb` — index, show, create
   2. `app/controllers/messages_controller.rb` — create with respond_to (html + turbo_stream)
   3. `app/models/message.rb` — add the `after_create_commit` broadcast callback

After all 15 specs pass, run `bin/rails server` and open two browser tabs to verify real-time delivery actually works.

## Tips

- **Hotwire is the Rails answer to React.** Turbo Drive intercepts every link and form, doing partial-page updates without writing any JS. Turbo Frames and Streams add finer-grained control. ActionCable + `turbo_stream_from` extends to real-time.
- **`broadcast_append_to room, target: "messages"`** does an enormous amount automatically. It serializes the new message, picks the right partial (`_message.html.erb`), broadcasts to anyone subscribed to that room's stream, and updates the DOM. One line.
- **`turbo_stream_from @room`** in the show view subscribes the browser to the room's stream. That's how the broadcast reaches the right tabs.
- **`format.turbo_stream`** in the controller responds with the Turbo Stream MIME type when the request asks for it. The `create.turbo_stream.erb` template handles what the *poster's* browser does with their own message (append + clear form).
- **Test the contract, not the connection.** The spec verifies you registered the broadcast callback. The actual ActionCable wire-up is exercised in production; trying to fully test it in unit specs is brittle.

## Stretch goals (build on top of the skeleton)

- **Stimulus for typing indicators** — show "alice is typing..." while another user has the input focused
- **Stimulus for auto-scroll** — scroll to bottom when a new message arrives
- **Presence** — list which users are currently in the room
- **Optimistic UI** — append the message immediately on submit, before server confirmation

## Running Tests

```bash
bundle exec rspec                            # All
bundle exec rspec spec/models/               # Just models
bundle exec rspec spec/requests/             # Just controllers
bundle exec rspec -e "Turbo Stream"          # Just broadcast tests
```

## Submission

Push to your fork. CI runs the test suite. When green, run `bin/rails server` locally, open two tabs, and watch your messages flow live. Then add at least one stretch goal and ship it.
