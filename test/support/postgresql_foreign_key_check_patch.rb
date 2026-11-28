# Backport of https://github.com/rails/rails/pull/58875
if ActiveRecord.version >= Gem::Version.new("8.1.5")
  raise "Rails #{ActiveRecord.version} likely includes rails/rails#58875: " \
    "remove #{__FILE__} and its require in test/test_helper.rb"
end

module PostgresqlForeignKeyCheckPatch
  def check_all_foreign_keys_valid!
    sql = <<~SQL
      do $$
        declare r record;
      BEGIN
      FOR r IN (
        SELECT FORMAT(
          'UPDATE pg_catalog.pg_constraint SET convalidated=false WHERE conname = ''%1$I'' AND connamespace::regnamespace = ''%2$I''::regnamespace AND conrelid::regclass = ''%2$I.%3$I''::regclass; ALTER TABLE %2$I.%3$I VALIDATE CONSTRAINT %1$I;',
          constraint_name,
          table_schema,
          table_name
        ) AS constraint_check
        FROM information_schema.table_constraints WHERE constraint_type = 'FOREIGN KEY'
      )
        LOOP
          EXECUTE (r.constraint_check);
        END LOOP;
      END;
      $$;
    SQL

    transaction(requires_new: true) do
      execute(sql)
    end
  end
end

ActiveSupport.on_load(:active_record_postgresqladapter) do
  prepend PostgresqlForeignKeyCheckPatch
end
