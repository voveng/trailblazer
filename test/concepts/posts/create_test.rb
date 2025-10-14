require 'test_helper'

class Posts::Operations::CreateTest < ActiveSupport::TestCase
  test "creates a valid post" do
    params = {
      title: "Test Title",
      content: "Test content for the post",
      author: "Test Author"
    }

    result = Posts::Operations::Create.(params: params)
    
    assert result.success?
    assert_equal "Test Title", result['model'].title
    assert_equal "Test content for the post", result['model'].content
    assert_equal "Test Author", result['model'].author
  end

  test "fails to create post with invalid parameters" do
    params = {
      title: "",
      content: "",
      author: ""
    }

    result = Posts::Operations::Create.(params: params)
    
    assert_not result.success?
    assert result['contract.default'].errors[:title].any?
    assert result['contract.default'].errors[:content].any?
    assert result['contract.default'].errors[:author].any?
  end
end