require "test_helper"

class SchoolAdmin::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get school_admin_dashboard_index_url
    assert_response :success
  end
end
