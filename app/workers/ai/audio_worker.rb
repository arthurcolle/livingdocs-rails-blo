module AI
  class AudioWorker < ApplicationWorker
    sidekiq_options queue: :ai_audio, retry: 3
    
    def perform(operation, user_id, file_path_or_text, options = {})
      log("Processing #{operation} for user ##{user_id}")
      
      begin
        user = User.find(user_id)
        service = OpenAiService.new
        
        case operation.to_sym
        when :transcribe
          response = transcribe(service, file_path_or_text, options)
          text = response["text"]
          save_transcription(user, file_path_or_text, text, options)
        when :translate
          response = translate(service, file_path_or_text, options)
          text = response["text"]
          save_translation(user, file_path_or_text, text, options)
        when :speech
          response = generate_speech(service, file_path_or_text, options)
          save_speech(user, file_path_or_text, response, options)
        else
          log("Unknown audio operation: #{operation}")
          return
        end
        
        log("Successfully processed #{operation} for user ##{user_id}")
        response
      rescue ActiveRecord::RecordNotFound
        log("User ##{user_id} not found")
      rescue => e
        log_error(e, { operation: operation, user_id: user_id, file_path_or_text: file_path_or_text, options: options })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def transcribe(service, file_path, options)
      language = options[:language]
      service.transcribe_audio(file_path: file_path, language: language)
    end
    
    def translate(service, file_path, options)
      service.translate_audio(file_path: file_path)
    end
    
    def generate_speech(service, text, options)
      voice = options[:voice] || "alloy"
      model = options[:model] || "tts-1"
      response_format = options[:response_format] || "mp3"
      speed = options[:speed] || 1.0
      
      service.generate_speech(
        text: text,
        voice: voice,
        model: model,
        response_format: response_format,
        speed: speed
      )
    end
    
    def save_transcription(user, file_path, text, options)
      # Implementation to save transcription
      log("Saved transcription for user ##{user.id}")
    end
    
    def save_translation(user, file_path, text, options)
      # Implementation to save translation
      log("Saved translation for user ##{user.id}")
    end
    
    def save_speech(user, text, audio_data, options)
      # Implementation to save generated speech
      output_path = options[:output_path]
      
      if output_path
        File.binwrite(output_path, audio_data)
        log("Saved speech audio to #{output_path} for user ##{user.id}")
      else
        # Generate a default path or handle this case
        default_path = "tmp/speeches/speech_#{user.id}_#{Time.now.to_i}.mp3"
        FileUtils.mkdir_p(File.dirname(default_path))
        File.binwrite(default_path, audio_data)
        log("Saved speech audio to #{default_path} for user ##{user.id}")
      end
    end
  end
end