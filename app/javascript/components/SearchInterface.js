import { Card, CardContent } from "./ui/card"
import { Button } from "./ui/button"
import { Badge } from "./ui/badge"
import { Avatar, AvatarFallback, AvatarImage } from "./ui/avatar"

class SearchInterface {
  static connect() {
    document.addEventListener('turbo:load', () => {
      this.initializeSearch()
    })
  }

  static initializeSearch() {
    // Chat history container
    const chatHistory = document.getElementById('chat-history')
    
    // Handle search form submissions
    const searchForm = document.querySelector('.search-form')
    if (searchForm) {
      searchForm.addEventListener('submit', (e) => {
        const searchInput = document.querySelector('input[name="term"]')
        if (searchInput && searchInput.value.trim() === '') {
          e.preventDefault()
          return
        }
        
        // Add "thinking" message to the chat history if it exists
        if (chatHistory) {
          this.addThinkingMessage(chatHistory)
        }
      })
    }
    
    // Handle quick action cards
    const actionCards = document.querySelectorAll('.quick-action-card')
    actionCards.forEach(card => {
      card.addEventListener('click', () => {
        const searchQuery = card.dataset.search
        if (searchQuery) {
          const searchInput = document.querySelector('input[name="term"]')
          if (searchInput) {
            searchInput.value = searchQuery
            searchForm.submit()
          }
        }
      })
    })
    
    // File upload handling with drag and drop
    const fileInput = document.getElementById('file-upload')
    if (fileInput) {
      // Drag and drop for the entire document
      document.addEventListener('dragover', (e) => {
        e.preventDefault()
        document.body.classList.add('drag-active')
      })
      
      document.addEventListener('dragleave', (e) => {
        if (e.target === document.documentElement) {
          document.body.classList.remove('drag-active')
        }
      })
      
      document.addEventListener('drop', (e) => {
        e.preventDefault()
        document.body.classList.remove('drag-active')
        
        // Handle file drop
        if (e.dataTransfer.files.length > 0) {
          fileInput.files = e.dataTransfer.files
          
          // Create a new FormData instance
          const formData = new FormData()
          
          // Append each file to the form data
          for (let i = 0; i < fileInput.files.length; i++) {
            formData.append('files[]', fileInput.files[i])
          }
          
          // Show upload message in chat
          if (chatHistory) {
            this.addFileUploadMessage(chatHistory, fileInput.files)
          }
          
          // Submit the files to the file upload endpoint
          fetch('/file_uploads', {
            method: 'POST',
            body: formData,
            headers: {
              'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]').content
            }
          })
          .then(response => response.json())
          .then(data => {
            if (data.success) {
              // Show success message
              if (chatHistory) {
                this.updateFileUploadMessage(chatHistory, data)
              }
            } else {
              // Show error message
              if (chatHistory) {
                this.updateFileUploadMessage(chatHistory, data, true)
              }
            }
          })
          .catch(error => {
            console.error('Error uploading files:', error)
            // Show error message
            if (chatHistory) {
              this.updateFileUploadMessage(chatHistory, { error: 'Failed to upload files' }, true)
            }
          })
        }
      })
    }
    
    // Initialize search filters toggle
    const settingsToggle = document.getElementById('settings-toggle')
    const settingsPanel = document.getElementById('settings-panel')
    
    if (settingsToggle && settingsPanel) {
      settingsToggle.addEventListener('click', () => {
        const isExpanded = settingsToggle.getAttribute('aria-expanded') === 'true'
        settingsToggle.setAttribute('aria-expanded', !isExpanded)
        
        if (isExpanded) {
          settingsPanel.classList.add('hidden')
        } else {
          settingsPanel.classList.remove('hidden')
        }
      })
    }
    
    // Initialize microphone button if supported
    const micButton = document.querySelector('button[title="Voice search"]')
    if (micButton && 'webkitSpeechRecognition' in window) {
      micButton.addEventListener('click', () => {
        const recognition = new webkitSpeechRecognition()
        recognition.continuous = false
        recognition.lang = 'en-US'
        
        recognition.onstart = () => {
          micButton.classList.add('recording')
          micButton.innerHTML = '<i class="fas fa-microphone-alt text-red-500"></i>'
        }
        
        recognition.onresult = (event) => {
          const transcript = event.results[0][0].transcript
          const searchInput = document.querySelector('input[name="term"]')
          if (searchInput) {
            searchInput.value = transcript
          }
        }
        
        recognition.onend = () => {
          micButton.classList.remove('recording')
          micButton.innerHTML = '<i class="fas fa-microphone"></i>'
          
          // Automatically submit the form after speech recognition
          setTimeout(() => {
            searchForm.submit()
          }, 500)
        }
        
        recognition.start()
      })
    } else if (micButton) {
      // Hide microphone button if speech recognition is not supported
      micButton.style.display = 'none'
    }
  }
  
  static addThinkingMessage(container) {
    const thinkingHtml = `
      <div class="thinking-message bg-white rounded-xl p-4 shadow border border-gray-200">
        <div class="flex items-start">
          <div class="flex-shrink-0">
            <div class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center">
              <i class="fas fa-robot text-white"></i>
            </div>
          </div>
          <div class="ml-3 flex-1">
            <div class="flex items-center">
              <div class="typing-indicator">
                <span></span>
                <span></span>
                <span></span>
              </div>
            </div>
          </div>
        </div>
      </div>
    `
    
    // Append thinking message to container
    container.insertAdjacentHTML('beforeend', thinkingHtml)
    
    // Scroll to the bottom
    container.scrollTop = container.scrollHeight
  }
  
  static addFileUploadMessage(container, files) {
    const fileNames = Array.from(files).map(file => file.name).join(', ')
    
    const uploadHtml = `
      <div id="file-upload-message" class="bg-white rounded-xl p-4 shadow border border-gray-200">
        <div class="flex items-start">
          <div class="flex-shrink-0">
            <div class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center">
              <i class="fas fa-robot text-white"></i>
            </div>
          </div>
          <div class="ml-3 flex-1">
            <p class="text-gray-900">Uploading files: ${fileNames}</p>
            <div class="mt-2">
              <div class="w-full bg-gray-200 rounded-full h-2.5">
                <div class="bg-blue-600 h-2.5 rounded-full upload-progress" style="width: 0%"></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    `
    
    // Append upload message to container
    container.insertAdjacentHTML('beforeend', uploadHtml)
    
    // Animate progress bar
    const progressBar = container.querySelector('.upload-progress')
    let progress = 0
    const interval = setInterval(() => {
      progress += 5
      if (progress >= 90) {
        clearInterval(interval)
      }
      progressBar.style.width = `${progress}%`
    }, 100)
    
    // Scroll to the bottom
    container.scrollTop = container.scrollHeight
  }
  
  static updateFileUploadMessage(container, data, isError = false) {
    const uploadMessage = container.querySelector('#file-upload-message')
    if (uploadMessage) {
      if (isError) {
        uploadMessage.innerHTML = `
          <div class="flex items-start">
            <div class="flex-shrink-0">
              <div class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center">
                <i class="fas fa-robot text-white"></i>
              </div>
            </div>
            <div class="ml-3 flex-1">
              <p class="text-gray-900">Failed to upload files</p>
              <p class="text-sm text-red-600 mt-1">${data.error || 'An error occurred during upload'}</p>
            </div>
          </div>
        `
      } else {
        uploadMessage.innerHTML = `
          <div class="flex items-start">
            <div class="flex-shrink-0">
              <div class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center">
                <i class="fas fa-robot text-white"></i>
              </div>
            </div>
            <div class="ml-3 flex-1">
              <p class="text-gray-900">Files uploaded successfully!</p>
              <div class="mt-2 grid grid-cols-1 gap-2">
                ${data.files.map(file => `
                  <div class="flex items-center p-2 bg-gray-50 rounded-lg">
                    <i class="fas fa-file-alt text-blue-500 mr-2"></i>
                    <span class="text-sm">${file.name}</span>
                    <span class="ml-auto text-xs text-gray-500">${this.formatFileSize(file.size)}</span>
                  </div>
                `).join('')}
              </div>
              <div class="mt-2">
                <button class="px-3 py-1 bg-blue-600 text-white text-sm rounded hover:bg-blue-700" onclick="document.querySelector('input[name=term]').value='analyze uploaded files'; document.querySelector('form.search-form').submit();">
                  Analyze files
                </button>
              </div>
            </div>
          </div>
        `
      }
    }
  }
  
  static formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes'
    const k = 1024
    const sizes = ['Bytes', 'KB', 'MB', 'GB']
    const i = Math.floor(Math.log(bytes) / Math.log(k))
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
  }
}

export default SearchInterface