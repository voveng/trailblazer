require 'test_helper'

class PostsControllerTest < ActionDispatch::IntegrationTest
  test 'should get new post form' do
    get new_post_url
    assert_response :success
  end

  test 'should create post with valid parameters' do
    post posts_url, params: {
      post: {
        title: 'Test Post Title',
        content: 'Test post content',
        author: 'Test Author'
      }
    }, as: :json  # Specify JSON request

    assert_response :created
    response_data = JSON.parse(response.body)
    assert_equal 'success', response_data['status']
    assert_equal 'Test Post Title', response_data['data']['title']
  end

  test 'should not create post with invalid parameters' do
    post posts_url, params: {
      post: {
        title: '',
        content: '',
        author: ''
      }
    }, as: :json  # Specify JSON request

    assert_response :unprocessable_entity
    response_data = JSON.parse(response.body)
    assert_equal 'error', response_data['status']
    assert response_data['errors'].present?
  end
end

