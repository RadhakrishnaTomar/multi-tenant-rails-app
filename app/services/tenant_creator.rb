class TenantCreator
  def self.create(name, slug)
    db_name = "tenant_#{slug}"
    tenant = Tenant.create!(name: name, slug: slug, db_name: db_name)

    system("createdb #{db_name}")

    ENV['TENANT_DB_NAME'] = db_name
    ActiveRecord::Base.establish_connection(:tenant_template)
    ActiveRecord::MigrationContext.new("db/tenant_migrate").migrate

    load Rails.root.join("db/tenant_seeds.rb")

    tenant
  end
end