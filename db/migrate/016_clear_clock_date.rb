Sequel.migration do
  up do
    from(:clock).delete
  end

  down do
  end
end
