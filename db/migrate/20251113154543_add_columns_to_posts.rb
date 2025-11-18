class AddColumnsToPosts < ActiveRecord::Migration[5.2]
  def change
    add_reference :posts, :user, foreign_key: true
    add_column :posts, :title, :string
    add_column :posts, :body, :text
    add_column :posts, :status, :string
  end
end
