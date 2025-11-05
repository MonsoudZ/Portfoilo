json.extract! client_website, :id, :client_name, :project_name, :description, :technologies, :live_url, :image_url, :featured, :completed_at, :created_at, :updated_at
json.url client_website_url(client_website, format: :json)
