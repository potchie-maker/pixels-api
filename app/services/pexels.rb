class Pexels
  include HTTParty
  base_uri "https://api.pexels.com"

  def initialize(auth)
    @options = { headers: { "Authorization": auth } }
  end

  def collection_media(collection_id)
    self.class.get("/v1/collections/#{collection_id}", @options)
  end
end
