class SemanticSearchService
  def initialize
    @jina = JinaClient.new
  end

  # Embed a single text and return embedding vector
  def embed_text(text)
    # JinaClient.embed returns array of embeddings
    embeddings = @jina.embed([{ text: text }])
    embeddings.first || []
  end

  # Search within a model's indexed documents by semantic similarity
  def search(model_class, query, limit: 25)
    # embed query
    q_vec = embed_text(query)
    return [] if q_vec.empty?
    # fetch all semantic documents for this model
    docs = SemanticDocument.where(document_type: model_class.name)
    # compute similarities
    scored = docs.map do |doc|
      vec = doc.vector
      sim = dot_product(q_vec, vec)
      [doc.document_id, sim]
    end
    # top results
    top = scored.sort_by { |_, sim| -sim }.first(limit)
    # fetch records preserving order
    ids = top.map(&:first)
    records = model_class.where(id: ids).index_by(&:id)
    ids.map { |i| records[i] }.compact
  end

  private

  # assume normalized vectors, so dot product = cosine similarity
  def dot_product(a, b)
    a.zip(b).map { |x, y| x * y }.sum
  end
end