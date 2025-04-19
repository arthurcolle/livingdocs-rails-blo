require 'faraday'
require 'json'

class JinaClient
  API_BASE = ENV.fetch('JINA_API_URL', 'https://api.jina.ai/v2')
  API_KEY = ENV['JINA_API_KEY']

  def initialize
    @conn = Faraday.new(url: API_BASE) do |f|
      f.request :json
      f.response :json, parser_options: { symbolize_names: true }
      f.adapter Faraday.default_adapter
    end
  end

  # Embed input texts/images
  # inputs: [{ text: '...', image: 'url or base64' }, ...]
  def embed(inputs, model: 'jina-clip-v2', output_dim: 1024, normalize: true, return_type: 'float')
    payload = {
      model: model,
      input: inputs,
      parameters: {
        output_dim: output_dim,
        normalize: normalize,
        return_type: return_type
      }
    }
    response = post('/embed', payload)
    # response structure assumed: { data: [ { embedding: [...] }, ... ] }
    response[:data].map { |item| item[:embedding] }
  end

  # Search API (if Jina supports search)
  def search(inputs, model: 'jina-clip-v2')
    payload = { model: model, input: inputs }
    response = post('/search', payload)
    response
  end

  private

  def post(path, payload)
    raise 'JINA_API_KEY missing' unless API_KEY
    resp = @conn.post(path) do |req|
      req.headers['Authorization'] = "Bearer #{API_KEY}"
      req.body = payload
    end
    if resp.status.between?(200, 299)
      resp.body
    else
      raise "Jina API error #{resp.status}: #{resp.body}" 
    end
  end
end