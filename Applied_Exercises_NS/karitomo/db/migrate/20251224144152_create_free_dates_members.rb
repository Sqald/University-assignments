class CreateFreeDatesMembers < ActiveRecord::Migration[7.0]
  def change
    create_table :free_dates_members do |t|
      t.references :free_date, null: false
      t.references :member, null: false

      t.timestamps
    end
  end
end
