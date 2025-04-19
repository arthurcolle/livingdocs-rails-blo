class Admin::ApiDocsController < ApplicationController
  before_action :authenticate_admin_user!
  layout 'active_admin'
  
  def index
    @admin_user = current_admin_user
  end
  
  def openai
    @admin_user = current_admin_user
    render 'openai_docs'
  end
end