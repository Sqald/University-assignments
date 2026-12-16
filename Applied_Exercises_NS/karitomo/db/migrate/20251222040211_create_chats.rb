class CreateChats < ActiveRecord::Migration[7.0]
  def change
    create_table :chats do |t|
      t.text :content, null: false
      t.references :member, null: false
      t.references :reservation, null: false

      t.timestamps
    end
  end
end
