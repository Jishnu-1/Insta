# Create some sample users
user1 = User.create!(name: "Alice Johnson", email: "alice@example.com")
user2 = User.create!(name: "Bob Smith", email: "bob@example.com")

# Create some posts for each user
user1.posts.create!(title: "My First Post", body: "This is the content of my first post.", status: "published")
user1.posts.create!(title: "Draft Post", body: "This is a draft post.", status: "draft")

user2.posts.create!(title: "Travel Adventures", body: "Sharing my travel experiences.", status: "published")
user2.posts.create!(title: "Tech Insights", body: "Thoughts on latest technology trends.", status: "published")

puts "Sample users and posts created successfully!"
