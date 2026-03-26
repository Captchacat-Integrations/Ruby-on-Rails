class SessionsController < ApplicationController
  BYEBOT_SITE_KEY = "bd1cc81b04564d3f899e" # Just an example sitekey so the widget shows up

  def new
    @site_key = BYEBOT_SITE_KEY
  end

  def create
    token = params["byebot-token"]
    username = params[:username]

    result = ByebotValidator.validate(token)

    if result[:valid]
      @username = username
      @message = "Form submitted successfully!"
      render :create
    else
      flash.now[:error] = "CAPTCHA validation failed: #{result[:message] || 'Unknown error'}"
      @site_key = BYEBOT_SITE_KEY
      render :new
    end
  end
end
