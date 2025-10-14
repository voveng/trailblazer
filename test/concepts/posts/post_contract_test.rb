require 'test_helper'

class Posts::Contract::PostContractTest < ActiveSupport::TestCase
  def setup
    @model = Post.new(title: nil, content: nil, author: nil)
    @contract = Posts::Contract::PostContract.new(@model)
  end

  test "valid post with all required fields" do
    result = @contract.validate(
      title: "Test Title",
      content: "Test content for the post",
      author: "Test Author"
    )
    assert result
  end

  test "invalid post without title" do
    result = @contract.validate(
      title: "",
      content: "Test content for the post",
      author: "Test Author"
    )
    assert_not result
    assert @contract.errors[:title].any?
  end

  test "invalid post without content" do
    result = @contract.validate(
      title: "Test Title",
      content: "",
      author: "Test Author"
    )
    assert_not result
    assert @contract.errors[:content].any?
  end

  test "invalid post without author" do
    result = @contract.validate(
      title: "Test Title",
      content: "Test content for the post",
      author: ""
    )
    assert_not result
    assert @contract.errors[:author].any?
  end

  test "invalid post with title too long" do
    result = @contract.validate(
      title: "a" * 101,
      content: "Test content for the post",
      author: "Test Author"
    )
    assert_not result
    assert @contract.errors[:title].any?
  end
end