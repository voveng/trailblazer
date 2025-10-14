class Posts::Operations::Delete < Trailblazer::Operation
  step :model
  step :delete
  fail :log_error

  def model(options, id:, **)
    options['model'] = Post.find(id)
  end

  def delete(options, **)
    options['model'].destroy
  end

  def log_error(options, **)
    puts 'Delete error: Post not found or could not be deleted' if options['model'].nil?
  end
end
