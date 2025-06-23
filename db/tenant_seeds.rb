User.create!(name: "Admin", email: "admin@example.com")
User.first.posts.create!(title: "Welcome", content: "Welcome to the tenant app!")
