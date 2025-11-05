json.extract! article, :id, :title, :slug, :content, :excerpt, :published_at, :author, :category, :tags, :featured, :image_url, :created_at, :updated_at
json.url article_url(article, format: :json)
