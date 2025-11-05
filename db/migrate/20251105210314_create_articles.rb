class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.string :title
      t.string :slug
      t.text :content
      t.text :excerpt
      t.datetime :published_at
      t.string :author
      t.string :category
      t.text :tags
      t.boolean :featured
      t.string :image_url

      t.timestamps
    end
  end
end
