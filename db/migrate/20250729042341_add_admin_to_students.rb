class AddAdminToStudents < ActiveRecord::Migration[8.0]
  def change
    add_column :students, :admin, :boolean, default: false, null: false
  end
end
