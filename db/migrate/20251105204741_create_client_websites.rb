class CreateClientWebsites < ActiveRecord::Migration[8.1]
  def change
    create_table :client_websites do |t|
      t.string :client_name
      t.string :project_name
      t.text :description
      t.text :technologies
      t.string :live_url
      t.string :image_url
      t.boolean :featured
      t.date :completed_at

      t.timestamps
    end
  end
end
