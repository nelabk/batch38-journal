require "test_helper"

class CategoryTest < ActiveSupport::TestCase

  test 'should not save a category with nil category name' do
    category = Category.new(category_name: nil, description: 'This is my body')
    assert_not category.save
  end

  test 'should save a valid category' do
    user = User.create(email: 'test@example.com', password: 'password123')
    category = Category.new(category_name: 'a category name', description: 'this will be saved', user: user)
    assert category.save
  end
end
