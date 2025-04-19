import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel"]
  
  connect() {
    // Close panel when clicking outside
    document.addEventListener('click', this.handleOutsideClick.bind(this))
    
    // Initialize voice recognition if available
    this.initVoiceRecognition()
  }
  
  disconnect() {
    document.removeEventListener('click', this.handleOutsideClick.bind(this))
  }
  
  toggleFilters(event) {
    event.preventDefault()
    this.panelTarget.classList.toggle('hidden')
  }
  
  handleOutsideClick(event) {
    const settingsToggle = document.getElementById('settings-toggle')
    
    if (this.panelTarget && !this.panelTarget.classList.contains('hidden') && 
        !this.panelTarget.contains(event.target) && 
        settingsToggle && !settingsToggle.contains(event.target)) {
      this.panelTarget.classList.add('hidden')
    }
  }
  
  updateFilters(event) {
    // Auto-submit form when filters change
    if (event.target.value !== "") {
      setTimeout(() => {
        event.target.form.requestSubmit()
      }, 300)
    }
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
    const voiceButton = document.getElementById('voice-search')
    if (!voiceButton) return
    
    // Check if browser supports speech recognition
    if ('webkitSpeechRecognition' in window || 'SpeechRecognition' in window) {
      const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition
      const recognition = new SpeechRecognition()
      
      recognition.continuous = false
      recognition.interimResults = false
      
      voiceButton.addEventListener('click', () => {
        // Visual feedback that recording is starting
        voiceButton.classList.add('text-red-500')
        voiceButton.classList.add('animate-pulse')
        
        recognition.start()
      })
      
      recognition.onresult = (event) => {
        const transcript = event.results[0][0].transcript
        const searchInput = document.querySelector('input[name=term]')
        if (searchInput) {
          searchInput.value = transcript
          searchInput.form.requestSubmit()
        }
      }
      
      recognition.onend = () => {
        // Remove visual feedback
        voiceButton.classList.remove('text-red-500')
        voiceButton.classList.remove('animate-pulse')
      }
      
      recognition.onerror = () => {
        // Remove visual feedback
        voiceButton.classList.remove('text-red-500')
        voiceButton.classList.remove('animate-pulse')
      }
    } else {
      // Hide the button if speech recognition is not supported
      voiceButton.style.display = 'none'
    }
  }
}
