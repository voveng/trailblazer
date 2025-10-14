class Posts::Contract::PostContract < Reform::Form
  property :title
  property :content
  property :author

  # Using ActiveModel validations compatible with Reform
  validates :title, presence: true, length: { minimum: 1, maximum: 100 }
  validates :content, presence: true, length: { minimum: 1, maximum: 5000 }
  validates :author, presence: true, length: { minimum: 1, maximum: 100 }
end
