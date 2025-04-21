import { Controller } from "@hotwired/stimulus"
import { cn } from "../utils/cn"

export default class extends Controller {
  static targets = ["panel", "searchInput", "voiceButton"]
  
  // Add a new method to handle form submission
  handleSearch(event) {
    if (event) event.preventDefault()
    
    // Check if search input is empty
    if (this.hasSearchInputTarget && !this.searchInputTarget.value.trim()) {
      return false
    }
    
    // Add thinking message to chat history
    this.addThinkingMessage()
    
    // Submit the form
    this.element.requestSubmit()
  }
  
  connect() {
    this.setupSearchAnimation()
    this.setupKeyboardShortcuts()
    
    // Use a bound method reference to avoid memory leaks
    this.boundHandleOutsideClick = this.handleOutsideClick.bind(this)
    document.addEventListener('click', this.boundHandleOutsideClick)
    
    // Initialize voice recognition if supported
    this.initVoiceRecognition()
    
    // Setup drag and drop for file upload
    this.setupDragAndDrop()
  }
  
  disconnect() {
    // Clean up event listeners to prevent memory leaks
    document.removeEventListener('click', this.boundHandleOutsideClick)
  }
  
  toggleFilters(event) {
    if (event) event.preventDefault()
    
    const isHidden = this.panelTarget.classList.contains('hidden')
    
    // Toggle visibility
    this.panelTarget.classList.toggle('hidden')
    
    // Update ARIA attributes
    this.panelTarget.setAttribute('aria-hidden', !isHidden)
    if (event && event.currentTarget) {
      event.currentTarget.setAttribute('aria-expanded', isHidden)
    }
    
    // Position the panel properly
    if (!isHidden) return
    
    const searchForm = document.querySelector('.search-form')
    if (searchForm) {
      const formRect = searchForm.getBoundingClientRect()
      this.panelTarget.style.width = `${formRect.width}px`
      this.panelTarget.style.left = `${formRect.left}px`
    }
  }
  
  handleOutsideClick(event) {
    // Get the toggle button by its data attribute
    const settingsToggle = document.querySelector('[data-action*="search-filters#toggleFilters"]')
    
    if (this.hasPanelTarget && 
        !this.panelTarget.classList.contains('hidden') && 
        !this.panelTarget.contains(event.target) && 
        settingsToggle && 
        !settingsToggle.contains(event.target)) {
      this.panelTarget.classList.add('hidden')
      this.panelTarget.setAttribute('aria-hidden', true)
      settingsToggle.setAttribute('aria-expanded', false)
    }
  }
  
  clearAllFilters(event) {
    if (event) event.preventDefault()
    
    // Clear all filter inputs except the search term
    const form = this.element
    const term = this.searchInputTarget.value
    
    form.reset()
    this.searchInputTarget.value = term
    
    form.requestSubmit()
  }
  
  removeFilter(event) {
    if (event) event.preventDefault()
    
    // Follow the link which has the updated URL without the specific filter
    const url = event.currentTarget.href
    window.location.href = url
  }
  
  updateFilters(event) {
    // Auto-submit when filters change
    if (this.submitTimeout) {
      clearTimeout(this.submitTimeout)
    }
    
    this.submitTimeout = setTimeout(() => {
      this.element.requestSubmit()
    }, 300)
  }
  
  setupSearchAnimation() {
    this.element.addEventListener("turbo:submit-start", () => {
      this.showSearchInProgress()
    })
    
    this.element.addEventListener("turbo:submit-end", () => {
      this.hideSearchInProgress()
    })
  }
  
  setupKeyboardShortcuts() {
    // Focus search input with / key
    document.addEventListener('keydown', (event) => {
      // Check if user is pressing / or ⌘+K
      if ((event.key === '/' || (event.key === 'k' && (event.metaKey || event.ctrlKey))) && 
          document.activeElement.tagName !== 'INPUT' && 
          document.activeElement.tagName !== 'TEXTAREA') {
        event.preventDefault()
        this.searchInputTarget.focus()
      }
    })
  }
  
  handleKeydown(event) {
    // Submit on Enter
    if (event.key === 'Enter' && !event.shiftKey) {
      event.preventDefault()
      this.handleSearch()
    }
    
    // Handle escape key to close filters panel
    if (event.key === 'Escape' && !this.panelTarget.classList.contains('hidden')) {
      this.panelTarget.classList.add('hidden')
      document.querySelector('[data-action*="search-filters#toggleFilters"]')?.setAttribute('aria-expanded', 'false')
    }
  }
  
  addThinkingMessage() {
    const chatHistory = document.getElementById("chat-history")
    if (!chatHistory) return
    
    // Create user message first
    if (this.hasSearchInputTarget && this.searchInputTarget.value.trim()) {
      const userMessage = document.createElement("div")
      userMessage.className = "bg-card rounded-xl p-4 shadow-sm border border-border"
      userMessage.innerHTML = `
        <div class="flex items-start">
          <div class="flex-shrink-0">
            <div class="w-10 h-10 rounded-full bg-secondary flex items-center justify-center">
              <i class="fas fa-user text-secondary-foreground"></i>
            </div>
          </div>
          <div class="ml-3 flex-1">
            <p class="text-card-foreground">${this.searchInputTarget.value}</p>
          </div>
        </div>
      `
      chatHistory.appendChild(userMessage)
    }
    
    // Create thinking message
    const thinkingMessage = document.createElement("div")
    thinkingMessage.id = "thinking-message"
    thinkingMessage.className = "bg-card rounded-xl p-6 shadow-sm border border-border"
    thinkingMessage.innerHTML = `
      <div class="flex items-start">
        <div class="flex-shrink-0">
          <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center">
            <i class="fas fa-robot text-primary-foreground"></i>
          </div>
        </div>
        <div class="ml-4 flex-1">
          <div class="typing-indicator">
            <span></span>
            <span></span>
            <span></span>
          </div>
        </div>
      </div>
    `
    
    chatHistory.appendChild(thinkingMessage)
    
    // Scroll to bottom
    chatHistory.scrollTop = chatHistory.scrollHeight
  }
  
  showSearchInProgress() {
    // Add a hidden message that will be displayed during search
    const chatHistory = document.getElementById("chat-history")
    if (!chatHistory) return
    
    if (!document.getElementById("thinking-message")) {
      this.addThinkingMessage()
    }
  }
  
  hideSearchInProgress() {
    // This will be handled by Turbo replacing the page content
  }
  
  setupDragAndDrop() {
    const fileInput = document.getElementById('file-upload')
    if (!fileInput) return
    
    // Prevent default drag behaviors
    ;['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
      document.addEventListener(eventName, (e) => {
        e.preventDefault()
        e.stopPropagation()
      }, false)
    })
    
    // Add visual cue when dragging over document
    ;['dragenter', 'dragover'].forEach(eventName => {
      document.addEventListener(eventName, () => {
        document.body.classList.add('drag-active')
      }, false)
    })
    
    ;['dragleave', 'drop'].forEach(eventName => {
      document.addEventListener(eventName, () => {
        document.body.classList.remove('drag-active')
      }, false)
    })
    
    // Handle dropped files
    document.addEventListener('drop', (e) => {
      if (e.dataTransfer.files.length) {
        fileInput.files = e.dataTransfer.files
        this.handleFileUpload(fileInput.files)
      }
    }, false)
    
    // Also handle files selected via the button
    fileInput.addEventListener('change', () => {
      if (fileInput.files.length) {
        this.handleFileUpload(fileInput.files)
      }
    }, false)
  }
  
  handleFileUpload(files) {
    if (!files || files.length === 0) return
    
    const chatHistory = document.getElementById("chat-history")
    if (!chatHistory) return
    
    // Create upload message
    const uploadMessage = document.createElement("div")
    uploadMessage.id = "file-upload-message"
    uploadMessage.className = "bg-card rounded-xl p-6 shadow-sm border border-border"
    
    const fileNames = Array.from(files).map(file => file.name).join(', ')
    
    uploadMessage.innerHTML = `
      <div class="flex items-start">
        <div class="flex-shrink-0">
          <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center">
            <i class="fas fa-robot text-primary-foreground"></i>
          </div>
        </div>
        <div class="ml-4 flex-1">
          <p class="text-card-foreground mb-3">Uploading ${files.length} file${files.length > 1 ? 's' : ''}...</p>
          <div class="mt-2">
            <div class="w-full bg-secondary rounded-full h-2">
              <div class="bg-primary h-2 rounded-full upload-progress" style="width: 0%"></div>
            </div>
          </div>
        </div>
      </div>
    `
    
    chatHistory.appendChild(uploadMessage)
    chatHistory.scrollTop = chatHistory.scrollHeight
    
    // Animate progress
    const progressBar = uploadMessage.querySelector('.upload-progress')
    let progress = 0
    const interval = setInterval(() => {
      progress += 5
      if (progress >= 90) {
        clearInterval(interval)
      }
      progressBar.style.width = `${progress}%`
    }, 100)
    
    // Create a new FormData instance
    const formData = new FormData()
    
    // Append each file to the form data
    for (let i = 0; i < files.length; i++) {
      formData.append('files[]', files[i])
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
      clearInterval(interval)
      progressBar.style.width = '100%'
      
      setTimeout(() => {
        if (data.success) {
          // Update message with success content
          uploadMessage.innerHTML = `
            <div class="flex items-start">
              <div class="flex-shrink-0">
                <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center">
                  <i class="fas fa-robot text-primary-foreground"></i>
                </div>
              </div>
              <div class="ml-4 flex-1">
                <p class="text-card-foreground">Files uploaded successfully!</p>
                
                <div class="mt-4 space-y-2">
                  ${Array.from(files).map(file => `
                    <div class="flex items-center p-3 bg-background rounded-lg border border-border">
                      <i class="fas fa-file-alt text-primary mr-3"></i>
                      <div class="flex-1">
                        <div class="text-sm font-medium text-foreground">${file.name}</div>
                        <div class="text-xs text-muted-foreground">${this.formatFileSize(file.size)}</div>
                      </div>
                      <span class="text-xs bg-secondary text-secondary-foreground px-2 py-1 rounded-full">
                        ${this.getFileType(file)}
                      </span>
                    </div>
                  `).join('')}
                </div>
                
                <div class="mt-4">
                  <button class="px-4 py-2 bg-primary text-primary-foreground rounded-md hover:bg-primary/90 transition-colors" 
                          onclick="document.querySelector('input[name=term]').value='analyze uploaded files'; document.querySelector('form.search-form').requestSubmit();">
                    <i class="fas fa-search mr-2"></i> Analyze these files
                  </button>
                </div>
              </div>
            </div>
          `
        } else {
          // Show error message
          uploadMessage.innerHTML = `
            <div class="flex items-start">
              <div class="flex-shrink-0">
                <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center">
                  <i class="fas fa-robot text-primary-foreground"></i>
                </div>
              </div>
              <div class="ml-4 flex-1">
                <p class="text-card-foreground mb-2">Failed to upload files</p>
                <p class="text-sm text-destructive">${data.error || 'An error occurred during upload'}</p>
                <button class="mt-4 px-3 py-1.5 bg-secondary text-secondary-foreground rounded-md hover:bg-secondary/80 transition-colors" 
                        onclick="document.getElementById('file-upload').click();">
                  <i class="fas fa-redo mr-1"></i> Try again
                </button>
              </div>
            </div>
          `
        }
      }, 500)
    })
    .catch(error => {
      clearInterval(interval)
      console.error('Error uploading files:', error)
      
      // Show error message
      uploadMessage.innerHTML = `
        <div class="flex items-start">
          <div class="flex-shrink-0">
            <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center">
              <i class="fas fa-robot text-primary-foreground"></i>
            </div>
          </div>
          <div class="ml-4 flex-1">
            <p class="text-card-foreground mb-2">Failed to upload files</p>
            <p class="text-sm text-destructive">Network error occurred during upload</p>
            <button class="mt-4 px-3 py-1.5 bg-secondary text-secondary-foreground rounded-md hover:bg-secondary/80 transition-colors" 
                    onclick="document.getElementById('file-upload').click();">
              <i class="fas fa-redo mr-1"></i> Try again
            </button>
          </div>
        </div>
      `
    })
  }
  
  formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes'
    const k = 1024
    const sizes = ['Bytes', 'KB', 'MB', 'GB']
    const i = Math.floor(Math.log(bytes) / Math.log(k))
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
  }
  
  getFileType(file) {
    const extension = file.name.split('.').pop().toLowerCase()
    
    const documentTypes = ['pdf', 'doc', 'docx', 'txt', 'rtf', 'odt']
    const imageTypes = ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'svg', 'webp']
    const spreadsheetTypes = ['xls', 'xlsx', 'csv', 'ods']
    const presentationTypes = ['ppt', 'pptx', 'odp']
    const codeTypes = ['js', 'py', 'java', 'c', 'cpp', 'cs', 'html', 'css', 'php', 'rb', 'go', 'rs', 'swift', 'ts']
    
    if (documentTypes.includes(extension)) return 'Document'
    if (imageTypes.includes(extension)) return 'Image'
    if (spreadsheetTypes.includes(extension)) return 'Spreadsheet'
    if (presentationTypes.includes(extension)) return 'Presentation'
    if (codeTypes.includes(extension)) return 'Code'
    
    return 'File'
  }
  
  initVoiceRecognition() {
    // Check if browser supports speech recognition
    if ('webkitSpeechRecognition' in window || 'SpeechRecognition' in window) {
      const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition
      this.recognition = new SpeechRecognition()
      
      this.recognition.continuous = false
      this.recognition.interimResults = false
      
      // Find voice button
      const voiceButton = document.querySelector('button[title="Voice search"]')
      if (voiceButton) {
        voiceButton.addEventListener('click', () => {
          // Visual feedback that recording is starting
          voiceButton.innerHTML = '<i class="fas fa-microphone-alt text-red-500"></i>'
          voiceButton.classList.add('animate-pulse')
          
          this.recognition.start()
          
          this.recognition.onresult = (event) => {
            const transcript = event.results[0][0].transcript
            if (this.hasSearchInputTarget) {
              this.searchInputTarget.value = transcript
              setTimeout(() => {
                this.handleSearch()
              }, 500)
            }
          }
          
          this.recognition.onend = () => {
            // Remove visual feedback
            voiceButton.innerHTML = '<i class="fas fa-microphone"></i>'
            voiceButton.classList.remove('animate-pulse')
          }
          
          this.recognition.onerror = () => {
            // Remove visual feedback
            voiceButton.innerHTML = '<i class="fas fa-microphone"></i>'
            voiceButton.classList.remove('animate-pulse')
          }
        })
      }
    } else {
      // Hide the button if speech recognition is not supported
      const voiceButton = document.querySelector('button[title="Voice search"]')
      if (voiceButton) {
        voiceButton.style.display = 'none'
      }
    }
  }
}