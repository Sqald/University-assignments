class CreateFreeDates < ActiveRecord::Migration[7.0]
  def change
    create_table :free_dates do |t|
      t.time :free_hour, null:false
      t.integer :weekday, null:false

      t.timestamps
    end
  end
end
