class PagesController < ApplicationController
  def home
    @featured_projects = Project.where(featured: true).limit(3)
    @featured_client_websites = ClientWebsite.where(featured: true).limit(3)
  end

  def about
  end
end
