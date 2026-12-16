class CreateReservations < ActiveRecord::Migration[7.0]
  def change
    create_table :reservations do |t|
      t.integer :status, null: false, default: 0
      t.datetime :meeting_at, null: false
      t.integer :hours, null: false, default: 1
      t.text :comment
      t.references :member
      t.references :rent

      t.timestamps
    end
  end
end
