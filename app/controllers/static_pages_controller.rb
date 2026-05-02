class StaticPagesController < ApplicationController
  def home
    @searched_id = params[:collection_id]

    unless @searched_id.blank?
      # Checking if :id is blank b/c the Pexels API "My Collection" request uses
      # the same uri, minus the collection :id. This unless block stops the get
      # request from happening since a blank :id still gives resolves #success?
      # to true. Now only one type of API request is possible.

      @response = Pexels.new.collection_media(@searched_id)
      # the correct :id is -> "izvtg3k"

      if @response.success?
        @media = @response["media"]
      else
        @message = "You don't have access to this collection, or it does not exist. Please, try again"
      end
    end
  end
end
