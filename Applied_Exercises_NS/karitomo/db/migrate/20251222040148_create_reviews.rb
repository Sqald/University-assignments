class CreateReviews < ActiveRecord::Migration[7.0]
  def change
    create_table :reviews do |t|
      t.references :reservation, null: false
      t.references :member, null: false
      t.integer :stars, null:false, default: 3
      t.text :comment

      t.timestamps
    end
  end
end
