Sequel.migration do
  up do
    older_duplicates = 'SELECT id FROM users WHERE id NOT IN (SELECT MAX(id) FROM users GROUP BY LOWER(email))'

    run "DELETE FROM job_offers WHERE user_id IN (#{older_duplicates})"
    run "DELETE FROM users WHERE id IN (#{older_duplicates})"
    run 'UPDATE users SET email = LOWER(email)'

    alter_table(:users) do
      add_index :email, unique: true
    end
  end

  down do
    alter_table(:users) do
      drop_index :email
    end
  end
end
