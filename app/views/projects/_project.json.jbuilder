json.extract! project, :id, :title, :description, :technologies, :github_url, :live_url, :image_url, :featured, :created_at, :updated_at
json.url project_url(project, format: :json)
