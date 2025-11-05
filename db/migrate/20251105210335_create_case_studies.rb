class CreateCaseStudies < ActiveRecord::Migration[8.1]
  def change
    create_table :case_studies do |t|
      t.string :title
      t.string :slug
      t.string :client_name
      t.string :project_type
      t.text :challenge
      t.text :solution
      t.text :results
      t.text :technologies
      t.string :duration
      t.string :image_url
      t.boolean :featured
      t.date :completed_at

      t.timestamps
    end
  end
end
