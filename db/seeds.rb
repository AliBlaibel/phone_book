# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Contact.find_or_create_by!(f_name: "John", l_name: "Doe")
Contact.find_or_create_by!(f_name: "Jane", l_name: "Smith")
Contact.find_or_create_by!(f_name: "Alice", l_name: "Johnson")
Contact.find_or_create_by!(f_name: "Bob", l_name: "Brown")
Contact.find_or_create_by!(f_name: "Charlie", l_name: "Davis")
Contact.find_or_create_by!(f_name: "Eve", l_name: "Miller")
Contact.find_or_create_by!(f_name: "Frank", l_name: "Wilson")
Contact.find_or_create_by!(f_name: "Grace", l_name: "Moore")
Contact.find_or_create_by!(f_name: "Hank", l_name: "Taylor")
Contact.find_or_create_by!(f_name: "Ivy", l_name: "Anderson")

Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "John", l_name: "Doe").id), email: "J.Doe@example.com", phone_number: "123-456-7890")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Ivy").id), email: "i.anderson@google.com", phone_number: "555-123-4567")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Ivy").id), phone_number: "555-765-4321")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Bob").id),phone_number: "444-555-6666")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Alice").id), phone_number: "333-222-1111")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Jane").id), email: "j.smith@example.com")
Info.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Charlie").id), email: "c.davis@example.com", phone_number: "777-888-9999")

Address.find_or_create_by!(contact_id: (Contact.find_by(f_name: "John", l_name: "Doe").id), street: "123 Main St", city: "Anytown", state: "CA", zip_code: "90210")
Address.find_or_create_by!(contact_id: (Contact.find_by(l_name: "Taylor").id), street: "456 Oak Ave", city: "Somewhere", state: "TX", zip_code: "73301")
Address.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Alice").id), street: "789 Pine Rd", city: "Elsewhere", state: "FL", zip_code: "33101")
Address.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Bob").id), street: "321 Maple St", city: "Hometown", state: "NY", zip_code: "10001")
Address.find_or_create_by!(contact_id: (Contact.find_by(f_name: "Eve").id), street: "654 Cedar Ave", city: "Uptown", state: "IL", zip_code: "60601")


