json.extract! info, :id, :email, :phone_number, :contact_id, :created_at, :updated_at
json.url info_url(info, format: :json)
