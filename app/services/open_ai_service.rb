class OpenAiService
  attr_reader :client
  
  def initialize
    @client = OpenAI::Client.new
  end
  
  # Chat endpoint wrapper
  def chat(model:, messages:, temperature: 0.7, max_tokens: nil, stream: nil)
    params = {
      model: model,
      messages: messages,
      temperature: temperature
    }
    
    params[:max_tokens] = max_tokens if max_tokens
    params[:stream] = stream if stream
    
    client.chat(parameters: params)
  end
  
  # Streaming chat wrapper
  def stream_chat(model:, messages:, temperature: 0.7, &block)
    params = {
      model: model,
      messages: messages,
      temperature: temperature,
      stream: proc do |chunk, _bytesize|
        if block_given?
          yield(chunk)
        else
          # Default processing
          content = chunk.dig("choices", 0, "delta", "content")
          print content if content
        end
      end
    }
    
    client.chat(parameters: params)
  end
  
  # Embeddings endpoint wrapper
  def embeddings(text:, model: "text-embedding-ada-002")
    client.embeddings(
      parameters: {
        model: model,
        input: text
      }
    )
  end
  
  # Image generation endpoint wrapper
  def generate_image(prompt:, size: "1024x1024", model: "dall-e-3", quality: "standard")
    client.images.generate(
      parameters: {
        prompt: prompt,
        model: model,
        size: size,
        quality: quality
      }
    )
  end
  
  # Moderations endpoint wrapper
  def moderate(text:)
    client.moderations(
      parameters: {
        input: text
      }
    )
  end
  
  # Whisper audio transcription
  def transcribe_audio(file_path:, language: nil)
    params = {
      model: "whisper-1",
      file: File.open(file_path, "rb")
    }
    
    params[:language] = language if language
    
    client.audio.transcribe(parameters: params)
  end
  
  # Whisper audio translation
  def translate_audio(file_path:)
    client.audio.translate(
      parameters: {
        model: "whisper-1",
        file: File.open(file_path, "rb")
      }
    )
  end
  
  # Speech generation
  def generate_speech(text:, voice: "alloy", model: "tts-1", response_format: "mp3", speed: 1.0)
    client.audio.speech(
      parameters: {
        model: model,
        input: text,
        voice: voice,
        response_format: response_format,
        speed: speed
      }
    )
  end
  
  # Files upload
  def upload_file(file_path:, purpose: "assistants")
    client.files.upload(
      parameters: {
        file: file_path,
        purpose: purpose
      }
    )
  end
  
  # Assistants API wrapper
  def create_assistant(model:, name:, instructions:, tools: [])
    client.assistants.create(
      parameters: {
        model: model,
        name: name,
        instructions: instructions,
        tools: tools
      }
    )
  end
  
  def create_thread
    client.threads.create
  end
  
  def add_message_to_thread(thread_id:, content:, role: "user")
    client.messages.create(
      thread_id: thread_id,
      parameters: {
        role: role,
        content: content
      }
    )
  end
  
  def run_thread(thread_id:, assistant_id:)
    client.runs.create(
      thread_id: thread_id,
      parameters: {
        assistant_id: assistant_id
      }
    )
  end
  
  def retrieve_run(thread_id:, run_id:)
    client.runs.retrieve(
      thread_id: thread_id,
      id: run_id
    )
  end
  
  def retrieve_thread_messages(thread_id:)
    client.messages.list(
      thread_id: thread_id
    )
  end
end