class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.string :title
      t.string :content
      t.string :image
      t.integer :reports

      t.timestamps
    end
  end
end
