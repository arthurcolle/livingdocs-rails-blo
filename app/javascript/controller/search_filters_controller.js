import { Controller } from "@hotwired/stimulus"

/**
 * Search Filters Controller
 * 
 * Handles search filter panel toggling and voice search functionality
 */
export default class extends Controller {
  static targets = ["panel", "voiceButton", "searchInput"]
  
  connect() {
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
    event.preventDefault()
    
    const isHidden = this.panelTarget.classList.contains('hidden')
    
    // Toggle visibility
    this.panelTarget.classList.toggle('hidden')
    
    // Update ARIA attributes
    this.panelTarget.setAttribute('aria-hidden', !isHidden)
    event.currentTarget.setAttribute('aria-expanded', isHidden)
    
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
    // Get the toggle button by its data attribute instead of ID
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
  
  updateFilters(event) {
    // Auto-submit form when filters change, with debounce
    if (this.submitTimeout) {
      clearTimeout(this.submitTimeout)
    }
    
    this.submitTimeout = setTimeout(() => {
      event.target.form.requestSubmit()
    }, 300)
  }
  
  removeFilter(event) {
    event.preventDefault()
    window.location.href = event.currentTarget.href
  }
  
  clearAllFilters(event) {
    event.preventDefault()
    window.location.href = event.currentTarget.href
  }
  
  handleKeydown(event) {
    // Handle keyboard shortcuts
    if (event.key === '/' && (event.ctrlKey || event.metaKey)) {
      event.preventDefault()
      event.target.focus()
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
      this.searchInputTarget.form.requestSubmit()
    }
  }
  
  endVoiceRecognition() {
    // Remove visual feedback
    if (this.hasVoiceButtonTarget) {
      this.voiceButtonTarget.classList.remove('text-red-500', 'animate-pulse')
    }
  }
}
