puts "🌱 Seeding default users..."

DEFAULT_PASSWORD = "Password@123"

users = [
  {
    email: "admin@example.com",
    first_name: "System",
    last_name: "Admin",
    role: "admin"
  },
  {
    email: "pm@example.com",
    first_name: "Production",
    last_name: "Manager",
    role: "product_manager" # pm
  },
  {
    email: "qc@example.com",
    first_name: "Quality",
    last_name: "Control",
    role: "qc"
  },
  {
    email: "supervisor@example.com",
    first_name: "Floor",
    last_name: "Supervisor",
    role: "supervisor"
  },
  {
    email: "operator@example.com",
    first_name: "Line",
    last_name: "Operator",
    role: "operator"
  }
]

users.each do |attrs|
  user = User.find_or_initialize_by(email: attrs[:email])

  user.assign_attributes(
    first_name: attrs[:first_name],
    last_name: attrs[:last_name],
    role: attrs[:role],
    password: DEFAULT_PASSWORD,
    password_confirmation: DEFAULT_PASSWORD,
    active: true
  )

  user.save!
  puts "✔ #{user.email} (#{user.role})"
end

puts "✅ User seeding completed."



USERS_CREDENTIALS = {
  admin: {
    email: "admin@example.com",
    password: "Password@123",
    role: "admin"
  },
  pm: {
    email: "pm@example.com",
    password: "Password@123",
    role: "product_manager"
  },
  qc: {
    email: "qc@example.com",
    password: "Password@123",
    role: "qc"
  },
  supervisor: {
    email: "supervisor@example.com",
    password: "Password@123",
    role: "supervisor"
  },
  operator: {
    email: "operator@example.com",
    password: "Password@123",
    role: "operator"
  }
}
