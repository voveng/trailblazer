class Posts::Operations::Update < Trailblazer::Operation
  step :model
  step Contract::Build(constant: Posts::Contract::PostContract)
  step Contract::Validate()
  step :validate_data
  step Contract::Persist()
  fail :log_error

  def model(options, params:, id:, **)
    options['model'] = Post.find(id)
  end

  def validate_data(options, params:, **)
    # Additional custom validation logic can go here
    # For now, returning true to continue the operation
    true
  end

  def log_error(options, params: nil, **)
    puts "Validation errors: #{options['contract.default'].errors.messages}" if options['contract.default']
  end
end
