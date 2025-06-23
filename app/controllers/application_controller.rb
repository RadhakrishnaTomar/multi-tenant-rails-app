class ApplicationController < ActionController::Base
  around_action :switch_tenant

  def switch_tenant(&action)
    tenant = Tenant.find_by(slug: params[:tenant])
    return render plain: "Tenant not found", status: 404 unless tenant

    ENV['TENANT_DB_NAME'] = tenant.db_name
    ActiveRecord::Base.connected_to(role: :writing) do
      ActiveRecord::Base.establish_connection(:tenant_template)
      action.call
    end
  end
end
