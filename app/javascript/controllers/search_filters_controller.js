import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel", "searchInput", "voiceButton"]
  
  connect() {
    this.setupSearchAnimation()
    this.setupKeyboardShortcuts()
    
    // Use a bound method reference to avoid memory leaks
    this.boundHandleOutsideClick = this.handleOutsideClick.bind(this)
    document.addEventListener('click', this.boundHandleOutsideClick)
    
    // Initialize voice recognition if available
    this.initVoiceRecognition()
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
      if (event.key === '/' && document.activeElement.tagName !== 'INPUT' && document.activeElement.tagName !== 'TEXTAREA') {
        event.preventDefault()
        this.searchInputTarget.focus()
      }
    })
  }
  
  handleKeydown(event) {
    // Submit on Enter
    if (event.key === 'Enter') {
      this.element.requestSubmit()
    }
    
    // Handle escape key to close filters panel
    if (event.key === 'Escape' && !this.panelTarget.classList.contains('hidden')) {
      this.panelTarget.classList.add('hidden')
      document.querySelector('[data-action*="search-filters#toggleFilters"]')?.setAttribute('aria-expanded', 'false')
    }
  }
  
  showSearchInProgress() {
    // Add loading effect to the chat history
    const chatHistory = document.getElementById("chat-history")
    if (!chatHistory) return
    
    // Create loading message
    if (!document.getElementById("search-loading-message")) {
      const loadingMessage = document.createElement("div")
      loadingMessage.id = "search-loading-message"
      loadingMessage.className = "bg-white rounded-xl p-4 shadow border border-gray-200"
      loadingMessage.innerHTML = `
        <div class="flex items-start">
          <div class="flex-shrink-0">
            <div class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center">
              <svg class="h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor">
                <path d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z"></path>
              </svg>
            </div>
          </div>
          <div class="ml-3 flex-1">
            <div class="flex items-center">
              <div class="animate-pulse flex space-x-2">
                <div class="h-2 w-2 bg-gray-300 rounded-full"></div>
                <div class="h-2 w-2 bg-gray-300 rounded-full"></div>
                <div class="h-2 w-2 bg-gray-300 rounded-full"></div>
              </div>
              <span class="ml-2 text-gray-500 text-sm">Searching...</span>
            </div>
          </div>
        </div>
      `
      
      chatHistory.appendChild(loadingMessage)
    }
  }
  
  hideSearchInProgress() {
    // Remove loading message
    const loadingMessage = document.getElementById("search-loading-message")
    if (loadingMessage) {
      loadingMessage.remove()
    }
  }
  
  initVoiceRecognition() {
    if (!this.hasVoiceButtonTarget) return
    
    // Check if browser supports speech recognition
    if ('webkitSpeechRecognition' in window || 'SpeechRecognition' in window) {
      const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition
      this.recognition = new SpeechRecognition()
      
      this.recognition.continuous = false
      this.recognition.interimResults = false
      
      this.voiceButtonTarget.addEventListener('click', this.startVoiceRecognition.bind(this))
      
      this.recognition.onresult = this.handleVoiceResult.bind(this)
      this.recognition.onend = this.endVoiceRecognition.bind(this)
      this.recognition.onerror = this.endVoiceRecognition.bind(this)
    } else {
      // Hide the button if speech recognition is not supported
      this.voiceButtonTarget.classList.add('hidden')
    }
  }
  
  startVoiceRecognition() {
    // Visual feedback that recording is starting
    this.voiceButtonTarget.classList.add('text-red-500', 'animate-pulse')
    this.recognition.start()
  }
  
  handleVoiceResult(event) {
    const transcript = event.results[0][0].transcript
    if (this.hasSearchInputTarget) {
      this.searchInputTarget.value = transcript
      this.element.requestSubmit()
    }
  }
  
  endVoiceRecognition() {
    // Remove visual feedback
    if (this.hasVoiceButtonTarget) {
      this.voiceButtonTarget.classList.remove('text-red-500', 'animate-pulse')
    }
  }
}
