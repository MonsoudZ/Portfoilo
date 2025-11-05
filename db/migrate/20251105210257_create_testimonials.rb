class CreateTestimonials < ActiveRecord::Migration[8.1]
  def change
    create_table :testimonials do |t|
      t.string :client_name
      t.string :company
      t.string :position
      t.text :content
      t.integer :rating
      t.string :image_url
      t.boolean :featured

      t.timestamps
    end
  end
end
