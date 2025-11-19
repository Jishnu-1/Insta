# Create sample users with Devise
puts "Creating sample users..."
user1 = User.create!(
  name: "Alice Johnson",
  email: "alice@example.com",
  password: "password123",
  password_confirmation: "password123"
)

user2 = User.create!(
  name: "Bob Smith",
  email: "bob@example.com",
  password: "password123",
  password_confirmation: "password123"
)

admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  password: "admin123",
  password_confirmation: "admin123"
)

puts "Creating sample posts..."
# Create posts for each user
post1 = user1.posts.create!(
  title: "My First Post", 
  body: "This is the content of my first post. Welcome to my Instagram-like platform!", 
  status: "published"
)

post2 = user1.posts.create!(
  title: "Draft Post", 
  body: "This is a draft post I'm still working on.", 
  status: "draft"
)

post3 = user2.posts.create!(
  title: "Travel Adventures", 
  body: "Sharing my travel experiences around the world. Check out this amazing sunset in Bali!", 
  status: "published"
)

post4 = user2.posts.create!(
  title: "Tech Insights", 
  body: "Thoughts on latest technology trends. AI is definitely changing the landscape of software development.", 
  status: "published"
)

puts "Creating sample comments..."
# Create comments on posts
comment1 = post3.comments.create!(user: user1, body: "Wow, that sounds amazing! Where else have you traveled?")
comment2 = post4.comments.create!(user: admin, body: "Great insights! What programming language are you using these days?")
comment3 = post1.comments.create!(user: user2, body: "Welcome to the platform! Looking forward to your content.")

puts "Adding some likes..."
# Add likes to posts
Like.create!(user: user2, likeable: post1) # Like alice's post
Like.create!(user: admin, likeable: post1) # Like alice's post
Like.create!(user: user1, likeable: post3) # Like bob's travel post

puts "Sample data created successfully!"
puts "\nTest credentials:"
puts "Admin: admin@example.com / admin123"
puts "Alice: alice@example.com / password123"
puts "Bob: bob@example.com / password123"
