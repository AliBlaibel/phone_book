json.extract! contact, :id, :f_name, :l_name, :image, :QR, :created_at, :updated_at
json.url contact_url(contact, format: :json)
