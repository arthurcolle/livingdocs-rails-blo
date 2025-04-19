module BrowserHelper
  # Determine if the user's browser prefers dark mode
  def prefer_dark_mode?
    return false unless request&.headers&.[]('HTTP_SEC_CH_PREFERS_COLOR_SCHEME') || request&.headers&.[]('HTTP_PREFERS_COLOR_SCHEME')
    
    request.headers['HTTP_SEC_CH_PREFERS_COLOR_SCHEME'] == 'dark' ||
    request.headers['HTTP_PREFERS_COLOR_SCHEME'] == 'dark'
  end
end
