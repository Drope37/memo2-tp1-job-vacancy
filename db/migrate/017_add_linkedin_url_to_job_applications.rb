Sequel.migration do
  up do
    add_column :job_applications, :linkedin_profile_url, String
  end

  down do
    drop_column :job_applications, :linkedin_profile_url
  end
end
