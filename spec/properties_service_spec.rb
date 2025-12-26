require 'rspec'
require_relative '../lib/easybroker'

RSpec.describe EasyBroker::PropertiesService do
  let(:fake_client) { double('Client') }

  it 'obtiene propiedades de múltiples páginas' do
    allow(fake_client).to receive(:get)
      .with('/v1/properties', limit: 50, page: 1)
      .and_return('content' => [{ 'title' => 'Casa Demo' }])

    allow(fake_client).to receive(:get)
      .with('/v1/properties', limit: 50, page: 2)
      .and_return('content' => [])

    service = described_class.new(fake_client)
    properties = service.all_properties

    expect(properties.size).to eq(1)
    expect(properties.first['title']).to eq('Casa Demo')
  end
end
