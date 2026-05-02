class Pexels
  include HTTParty
  base_uri "https://api.pexels.com"
  headers authorization: Rails.application.credentials.dig(:pexels, :api_key)

  def collection_media(collection_id)
    self.class.get("/v1/collections/#{collection_id}")
  end
end
