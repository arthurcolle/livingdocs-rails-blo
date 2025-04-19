module Api
  module V1
    module Openai
      class AudioController < Api::V1::Openai::BaseController
        def transcribe
          # Validate parameters
          unless params[:file].present?
            return render_error('File parameter is required')
          end
          
          # Get parameters
          file = params[:file]
          language = params[:language]
          
          begin
            # Save the uploaded file temporarily
            temp_file_path = save_temp_file(file)
            
            # Use worker for async processing if specified
            if params[:async] && current_user
              job_id = AI::AudioWorker.perform_async(
                :transcribe,
                current_user.id,
                temp_file_path,
                { language: language }
              )
              
              render json: { 
                status: 'processing',
                job_id: job_id,
                message: 'Audio transcription request is being processed asynchronously.'
              }
            else
              # Direct API call
              response = openai_service.transcribe_audio(
                file_path: temp_file_path,
                language: language
              )
              
              render json: response
            end
          rescue => e
            render_error("Error processing transcription request: #{e.message}")
          ensure
            # Clean up temporary file
            FileUtils.rm_f(temp_file_path) if temp_file_path && File.exist?(temp_file_path)
          end
        end
        
        def translate
          # Validate parameters
          unless params[:file].present?
            return render_error('File parameter is required')
          end
          
          # Get parameters
          file = params[:file]
          
          begin
            # Save the uploaded file temporarily
            temp_file_path = save_temp_file(file)
            
            # Use worker for async processing if specified
            if params[:async] && current_user
              job_id = AI::AudioWorker.perform_async(
                :translate,
                current_user.id,
                temp_file_path,
                {}
              )
              
              render json: { 
                status: 'processing',
                job_id: job_id,
                message: 'Audio translation request is being processed asynchronously.'
              }
            else
              # Direct API call
              response = openai_service.translate_audio(
                file_path: temp_file_path
              )
              
              render json: response
            end
          rescue => e
            render_error("Error processing translation request: #{e.message}")
          ensure
            # Clean up temporary file
            FileUtils.rm_f(temp_file_path) if temp_file_path && File.exist?(temp_file_path)
          end
        end
        
        def speech
          # Validate parameters
          unless params[:input].present?
            return render_error('Input parameter is required')
          end
          
          # Get parameters with defaults
          input = params[:input]
          voice = params[:voice] || 'alloy'
          model = params[:model] || 'tts-1'
          response_format = params[:response_format] || 'mp3'
          speed = params[:speed] || 1.0
          
          begin
            # Use worker for async processing if specified
            if params[:async] && current_user
              job_id = AI::AudioWorker.perform_async(
                :speech,
                current_user.id,
                input,
                {
                  voice: voice,
                  model: model,
                  response_format: response_format,
                  speed: speed,
                  output_path: params[:output_path]
                }
              )
              
              render json: { 
                status: 'processing',
                job_id: job_id,
                message: 'Speech generation request is being processed asynchronously.'
              }
            else
              # Direct API call
              audio_data = openai_service.generate_speech(
                text: input,
                voice: voice,
                model: model,
                response_format: response_format,
                speed: speed.to_f
              )
              
              # Send the audio file as a response
              send_data audio_data, 
                        type: "audio/#{response_format}", 
                        disposition: 'attachment', 
                        filename: "speech.#{response_format}"
            end
          rescue => e
            render_error("Error processing speech request: #{e.message}")
          end
        end
        
        private
        
        def save_temp_file(file)
          # Create a temporary directory if it doesn't exist
          temp_dir = Rails.root.join('tmp', 'audio')
          FileUtils.mkdir_p(temp_dir)
          
          # Generate a unique filename
          filename = "#{SecureRandom.uuid}-#{file.original_filename}"
          temp_file_path = File.join(temp_dir, filename)
          
          # Save the file
          File.open(temp_file_path, 'wb') do |f|
            f.write(file.read)
          end
          
          temp_file_path
        end
      end
    end
  end
end