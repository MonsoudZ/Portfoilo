require "test_helper"

class CaseStudiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @case_study = case_studies(:one)
  end

  test "should get index" do
    get case_studies_url
    assert_response :success
  end

  test "should get new" do
    get new_case_study_url
    assert_response :success
  end

  test "should create case_study" do
    assert_difference("CaseStudy.count") do
      post case_studies_url, params: { case_study: { challenge: @case_study.challenge, client_name: @case_study.client_name, completed_at: @case_study.completed_at, duration: @case_study.duration, featured: @case_study.featured, image_url: @case_study.image_url, project_type: @case_study.project_type, results: @case_study.results, slug: @case_study.slug, solution: @case_study.solution, technologies: @case_study.technologies, title: @case_study.title } }
    end

    assert_redirected_to case_study_url(CaseStudy.last)
  end

  test "should show case_study" do
    get case_study_url(@case_study)
    assert_response :success
  end

  test "should get edit" do
    get edit_case_study_url(@case_study)
    assert_response :success
  end

  test "should update case_study" do
    patch case_study_url(@case_study), params: { case_study: { challenge: @case_study.challenge, client_name: @case_study.client_name, completed_at: @case_study.completed_at, duration: @case_study.duration, featured: @case_study.featured, image_url: @case_study.image_url, project_type: @case_study.project_type, results: @case_study.results, slug: @case_study.slug, solution: @case_study.solution, technologies: @case_study.technologies, title: @case_study.title } }
    assert_redirected_to case_study_url(@case_study)
  end

  test "should destroy case_study" do
    assert_difference("CaseStudy.count", -1) do
      delete case_study_url(@case_study)
    end

    assert_redirected_to case_studies_url
  end
end
