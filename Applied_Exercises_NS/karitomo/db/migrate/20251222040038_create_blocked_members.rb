class CreateBlockedMembers < ActiveRecord::Migration[7.0]
  def change
    create_table :blocked_members do |t|
      t.references :member, null:false
      t.references :blocked, null:false

      t.timestamps
    end
    add_foreign_key :blocked_members, :members, column: :blocked_id
  end
end
