require "test_helper"


class CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "test@example.com", password: "password", password_confirmation: "password")
    sign_in @user

    @category = Category.create!(category_name: "Test Category", user: @user)
  end


  test 'should get categories index' do
    get '/categories'
    assert_response :success
  end
end
