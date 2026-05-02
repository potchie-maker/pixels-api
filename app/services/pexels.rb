class Pexels
  include HTTParty
  base_uri "https://api.pexels.com"

  def initialize
    @options = { headers: { authorization: Rails.application.credentials.dig(:pexels, :api_key) } }
  end

  def collection_media(collection_id)
    self.class.get("/v1/collections/#{collection_id}", @options)
  end
end
