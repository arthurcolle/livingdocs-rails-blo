class SemanticDocument < ApplicationRecord
  belongs_to :document, polymorphic: true

  # Store embeddings as vector
  validates :vector, presence: true

  # Find similar documents by vector similarity
  def self.find_similar(query_vector, limit: 10, threshold: 0.7)
    # Since we don't have pgvector, we'll use a basic approach with random selection
    # In a production environment, you should use pgvector or a vector database
    order(Arel.sql("RANDOM()")).limit(limit)
  end
  
  # Generate embeddings for a document
  def self.generate_embeddings(content)
    # This would normally call an AI service to generate embeddings
    # For now, we'll create a mock implementation that creates random vectors
    # In production, you'd use something like OpenAI's embedding API
    
    # Create a vector with 1536 dimensions (OpenAI's embedding size)
    Array.new(384) { rand(-1.0..1.0) }
  end
  
  # Create semantic document with embeddings
  def self.create_with_embeddings(document, content)
    embedding = generate_embeddings(content)
    create(document: document, vector: embedding)
  end
  
  # Update embeddings for a document
  def update_embeddings(content)
    update(vector: self.class.generate_embeddings(content))
  end
  
  # Calculate cosine similarity between two vectors
  def self.cosine_similarity(vec1, vec2)
    # Ensure vectors are the same length
    return 0 unless vec1.length == vec2.length
    
    # Calculate dot product
    dot_product = vec1.zip(vec2).map { |a, b| a * b }.sum
    
    # Calculate magnitude of vectors
    mag1 = Math.sqrt(vec1.map { |x| x ** 2 }.sum)
    mag2 = Math.sqrt(vec2.map { |x| x ** 2 }.sum)
    
    # Calculate cosine similarity
    dot_product / (mag1 * mag2)
  end
end