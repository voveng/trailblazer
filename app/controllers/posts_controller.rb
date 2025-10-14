class PostsController < ApplicationController
  def index
    @posts = Post.all
  end

  def new
    @contract = Posts::Contract::PostContract.new(Post.new)
  end

  def create
    reform_params = extract_reform_params(params)
    result = Posts::Operations::Create.call(params: reform_params)

    if result.success?
      respond_to do |format|
        format.html { redirect_to posts_path, notice: 'Post was successfully created.' }
        format.json do
          render json: { status: 'success', data: { title: result['model'].title, content: result['model'].content,
                                                    author: result['model'].author, id: result['model'].id } },
                 status: :created
        end
      end
    else
      @contract = Posts::Contract::PostContract.new(Post.new)
      @contract.validate(reform_params) # Apply the failed params to show errors

      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json do
          render json: { status: 'error', errors: result['contract.default'].errors }, status: :unprocessable_entity
        end
      end
    end
  end

  def edit
    @post = Post.find(params[:id])
    @contract = Posts::Contract::PostContract.new(@post)
  end

  def update
    reform_params = extract_reform_params(params)
    result = Posts::Operations::Update.call(params: reform_params, id: params[:id])

    if result.success?
      respond_to do |format|
        format.html { redirect_to posts_path, notice: 'Post was successfully updated.' }
        format.json do
          render json: { status: 'success', data: { title: result['model'].title, content: result['model'].content, author: result['model'].author, id: result['model'].id } },
                 status: :ok
        end
      end
    else
      @post = Post.find(params[:id])
      @contract = Posts::Contract::PostContract.new(@post)
      @contract.validate(reform_params)

      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json do
          render json: { status: 'error', errors: result['contract.default'].errors }, status: :unprocessable_entity
        end
      end
    end
  end

  def destroy
    result = Posts::Operations::Delete.call(id: params[:id])

    respond_to do |format|
      if result.success?
        format.html { redirect_to posts_path, notice: 'Post was successfully deleted.' }
        format.json { head :no_content }
      else
        format.html { redirect_to posts_path, alert: 'Error deleting post.' }
        format.json do
          render json: { status: 'error', message: 'Could not delete post' }, status: :unprocessable_entity
        end
      end
    end
  end

  private

  def extract_reform_params(params)
    # The form may send parameters as nested under the contract name
    if params[:posts_contract_post_contract]
      params[:posts_contract_post_contract].permit(:title, :content, :author).to_h
    elsif params[:post]
      params[:post].permit(:title, :content, :author).to_h
    else
      {}
    end
  end
end
