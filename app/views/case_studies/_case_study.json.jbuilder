json.extract! case_study, :id, :title, :slug, :client_name, :project_type, :challenge, :solution, :results, :technologies, :duration, :image_url, :featured, :completed_at, :created_at, :updated_at
json.url case_study_url(case_study, format: :json)
