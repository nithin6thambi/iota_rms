class CreateDevices < ActiveRecord::Migration[8.1]
  def change
    create_table :devices do |t|
      t.string :device_code, null: false
      t.string :device_type, null: false
      t.boolean :active, default: true

      t.timestamps
    end

    add_index :devices, :device_code, unique: true
  end
end
