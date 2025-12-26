module EasyBroker
  class PropertiesService
    PER_PAGE = 50

    def initialize(client)
      @client = client
    end

    def all_properties
      page = 1
      properties = []

      loop do
        response = @client.get(
          '/v1/properties',
          limit: PER_PAGE,
          page: page
        )

        batch = response['content']
        break if batch.empty?

        properties.concat(batch)
        page += 1
      end

      properties
    end

    def print_titles
      all_properties.each do |property|
        puts property['title']
      end
    end
  end
end
