class CreateBookmarks < ActiveRecord::Migration[7.0]
  def change
    create_table :bookmarks do |t|
      t.references :member, null:false
      t.references :bookmarked, null:false

      t.timestamps
    end
    add_foreign_key :bookmarks, :members, column: :bookmarked_id
  end
end
