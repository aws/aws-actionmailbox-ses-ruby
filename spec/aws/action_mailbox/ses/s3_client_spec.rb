# frozen_string_literal: true

describe Aws::ActionMailbox::SES::S3Client do
  before do
    described_class.instance_variable_set(:@client, nil)
    described_class.instance_variable_set(:@client_plain, nil)
  end

  after do
    described_class.instance_variable_set(:@client, nil)
    described_class.instance_variable_set(:@client_plain, nil)
    Rails.configuration.action_mailbox.ses.s3_client = nil
    Rails.configuration.action_mailbox.ses.s3_client_options = {}
  end

  it 'does not duplicate a configured user agent framework' do
    Rails.configuration.action_mailbox.ses.s3_client_options = {
      stub_responses: true,
      user_agent_frameworks: ['aws-actionmailbox-ses']
    }

    client = described_class.client

    expect(client.config.user_agent_frameworks).to eq(['aws-actionmailbox-ses'])
  end

  it 'adds its user agent framework to a configured client' do
    client = Aws::S3::Client.new(
      stub_responses: true,
      user_agent_frameworks: ['other-framework']
    )
    Rails.configuration.action_mailbox.ses.s3_client = client

    expect(described_class.client).to be(client)
    expect(client.config.user_agent_frameworks).to eq(
      %w[other-framework aws-actionmailbox-ses]
    )
  end
end
