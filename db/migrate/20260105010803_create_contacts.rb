class CreateContacts < ActiveRecord::Migration[8.1]
  def change
    create_table :contacts do |t|
      t.string :f_name
      t.string :l_name
      t.text :image
      t.text :QR

      t.timestamps
    end
  end
end
