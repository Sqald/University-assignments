class CreateTagsMembers < ActiveRecord::Migration[7.0]
  def change
    create_table :tags_members do |t|
      t.references :member, null:false
      t.references :tag, null:false

      t.timestamps
    end
  end
end
