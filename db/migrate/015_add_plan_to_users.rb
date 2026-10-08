Sequel.migration do
  up do
    add_column :users, :plan, String, null: false, default: 'Free'
  end

  down do
    drop_column :users, :plan
  end
end
