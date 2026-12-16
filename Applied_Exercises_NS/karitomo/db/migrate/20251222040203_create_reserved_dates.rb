class CreateReservedDates < ActiveRecord::Migration[7.0]
  def change
    create_table :reserved_dates do |t|
      t.references :member, null: false
      t.references :reservation, null: false
      t.datetime :date, null: false

      t.timestamps
    end
  end
end
