json.extract! testimonial, :id, :client_name, :company, :position, :content, :rating, :image_url, :featured, :created_at, :updated_at
json.url testimonial_url(testimonial, format: :json)
