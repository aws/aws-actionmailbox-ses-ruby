# frozen_string_literal: true

require 'aws-sdk-s3'

module Aws
  module ActionMailbox
    module SES
      # @api private
      class S3Client
        class << self
          def client
            @client ||= register_user_agent_framework(
              ::Rails.configuration.action_mailbox.ses.s3_client || build_client
            )
          end

          def client_plain
            @client_plain ||= register_user_agent_framework(build_client)
          end

          private

          def build_client
            Aws::S3::Client.new(
              **::Rails.configuration.action_mailbox.ses.s3_client_options
            )
          end

          def register_user_agent_framework(client)
            frameworks = client.config.user_agent_frameworks
            framework = 'aws-actionmailbox-ses'
            frameworks << framework unless frameworks.include?(framework)
            client
          end
        end
      end
    end
  end
end
