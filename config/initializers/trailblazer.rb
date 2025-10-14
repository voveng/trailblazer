# frozen_string_literal: true

# Configure Zeitwerk to handle Trailblazer concepts directory
Rails.autoloaders.main.push_dir(Rails.root.join("app", "concepts"))