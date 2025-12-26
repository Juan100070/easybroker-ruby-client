require_relative 'lib/easybroker'

client = EasyBroker::Client.new(
  'l7u502p8v46ba3ppgvj5y2aad50lb9'
)

service = EasyBroker::PropertiesService.new(client)
service.print_titles
