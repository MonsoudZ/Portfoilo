require "test_helper"

class ClientWebsitesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client_website = client_websites(:one)
  end

  test "should get index" do
    get client_websites_url
    assert_response :success
  end

  test "should get new" do
    get new_client_website_url
    assert_response :success
  end

  test "should create client_website" do
    assert_difference("ClientWebsite.count") do
      post client_websites_url, params: { client_website: { client_name: @client_website.client_name, completed_at: @client_website.completed_at, description: @client_website.description, featured: @client_website.featured, image_url: @client_website.image_url, live_url: @client_website.live_url, project_name: @client_website.project_name, technologies: @client_website.technologies } }
    end

    assert_redirected_to client_website_url(ClientWebsite.last)
  end

  test "should show client_website" do
    get client_website_url(@client_website)
    assert_response :success
  end

  test "should get edit" do
    get edit_client_website_url(@client_website)
    assert_response :success
  end

  test "should update client_website" do
    patch client_website_url(@client_website), params: { client_website: { client_name: @client_website.client_name, completed_at: @client_website.completed_at, description: @client_website.description, featured: @client_website.featured, image_url: @client_website.image_url, live_url: @client_website.live_url, project_name: @client_website.project_name, technologies: @client_website.technologies } }
    assert_redirected_to client_website_url(@client_website)
  end

  test "should destroy client_website" do
    assert_difference("ClientWebsite.count", -1) do
      delete client_website_url(@client_website)
    end

    assert_redirected_to client_websites_url
  end
end
