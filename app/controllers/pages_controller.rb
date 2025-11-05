class PagesController < ApplicationController
  def home
    @featured_projects = Project.where(featured: true).limit(3)
    @featured_client_websites = ClientWebsite.where(featured: true).limit(3)
  end

  def about
  end

  def contact
  end

  def services
  end

  def resume
  end
end
