import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel", "searchInput"]
  
  connect() {
    this.setupSearchAnimation()
    this.setupKeyboardShortcuts()
  }
  
  toggleFilters() {
    this.panelTarget.classList.toggle("hidden")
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
    this.element.requestSubmit()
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
}

// Add this to your CSS (application.css or similar)
// @keyframes highlight {
//   0% { opacity: 0.8; }
//   100% { opacity: 0; }
// }
// .animate-highlight {
//   animation: highlight 2s ease-out forwards;
// }