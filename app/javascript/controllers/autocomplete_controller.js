import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["results"]
  
  connect() {
    this.debounceTimer = null
    this.minChars = 2
    this.visible = false
  }
  
  search(event) {
    const term = event.target.value.trim()
    
    if (term.length < this.minChars) {
      this.hideResults()
      return
    }
    
    // Debounce the search to avoid too many requests
    clearTimeout(this.debounceTimer)
    this.debounceTimer = setTimeout(() => {
      this.fetchSuggestions(term)
    }, 300)
  }
  
  // Show loading indicator in the results dropdown
  showLoading() {
    this.resultsTarget.innerHTML = `
      <div class="p-3 text-center">
        <span class="inline-block animate-pulse">
          <svg class="w-6 h-6 text-blue-500" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <circle cx="12" cy="12" r="10" stroke-width="4" stroke-dasharray="30 30" stroke-dashoffset="0" stroke-linecap="round" />
          </svg>
        </span>
        <span class="ml-2 text-gray-500">Searching...</span>
      </div>
    `
    this.showResults()
  }
  
  async fetchSuggestions(term) {
    this.showLoading()
    
    try {
      const response = await fetch(`/search/suggestions?term=${encodeURIComponent(term)}`)
      if (!response.ok) throw new Error('Network response was not ok')
      
      const suggestions = await response.json()
      this.renderSuggestions(suggestions, term)
    } catch (error) {
      console.error('Error fetching suggestions:', error)
      this.resultsTarget.innerHTML = `
        <div class="p-3 text-center text-red-500">
          Error loading suggestions
        </div>
      `
    }
  }
  
  renderSuggestions(suggestions, term) {
    if (suggestions.length === 0) {
      this.resultsTarget.innerHTML = `
        <div class="p-3 text-center text-gray-500">
          No suggestions found
        </div>
      `
      return
    }
    
    const html = `
      <div class="py-2">
        ${this.renderSearchSuggestion(term)}
        
        ${this.groupSuggestionsByType(suggestions).map(group => `
          <div class="suggestion-group">
            <div class="px-3 py-1 text-xs font-medium text-gray-500 bg-gray-50">
              ${group.type}
            </div>
            ${group.items.map(suggestion => this.renderSuggestionItem(suggestion)).join('')}
          </div>
        `).join('')}
      </div>
    `
    
    this.resultsTarget.innerHTML = html
    this.bindSuggestionEvents()
  }
  
  renderSearchSuggestion(term) {
    return `
      <a href="/search?term=${encodeURIComponent(term)}" class="suggestion-item block px-4 py-2 hover:bg-blue-50 cursor-pointer">
        <div class="flex items-center">
          <div class="mr-3 text-blue-500">
            <i class="fas fa-search"></i>
          </div>
          <div>
            <div class="font-medium">Search for "${term}"</div>
          </div>
        </div>
      </a>
    `
  }
  
  groupSuggestionsByType(suggestions) {
    // Remove the "search" suggestion
    const filteredSuggestions = suggestions.filter(s => s.model !== 'search')
    
    // Group by model type
    const groupedByType = filteredSuggestions.reduce((acc, suggestion) => {
      const type = suggestion.model
      if (!acc[type]) {
        acc[type] = []
      }
      acc[type].push(suggestion)
      return acc
    }, {})
    
    // Convert to array format for rendering
    return Object.entries(groupedByType).map(([type, items]) => ({
      type: type.replace(/([A-Z])/g, ' $1').trim(), // Add spaces before capital letters
      items
    }))
  }
  
  renderSuggestionItem(suggestion) {
    return `
      <a href="${suggestion.path}" class="suggestion-item block px-4 py-2 hover:bg-blue-50 cursor-pointer" data-suggestion-id="${suggestion.id}" data-suggestion-type="${suggestion.model}">
        <div class="flex items-center">
          <div class="mr-3 text-gray-400">
            ${this.getIconForType(suggestion.model)}
          </div>
          <div class="truncate">
            <div class="font-medium">${suggestion.name}</div>
          </div>
        </div>
      </a>
    `
  }
  
  getIconForType(type) {
    const icons = {
      Team: '<i class="fas fa-users"></i>',
      Project: '<i class="fas fa-project-diagram"></i>',
      LlmModel: '<i class="fas fa-robot"></i>',
      Organization: '<i class="fas fa-building"></i>',
      Agent: '<i class="fas fa-user-astronaut"></i>',
      Prompt: '<i class="fas fa-comment-dots"></i>',
      KnowledgeBase: '<i class="fas fa-book"></i>',
      Article: '<i class="fas fa-file-alt"></i>',
      User: '<i class="fas fa-user"></i>'
    }
    
    return icons[type] || '<i class="fas fa-file"></i>'
  }
  
  bindSuggestionEvents() {
    this.element.querySelectorAll('.suggestion-item').forEach(item => {
      item.addEventListener('click', e => {
        if (!e.target.closest('a').hasAttribute('data-turbo-method')) {
          this.hideResults()
        }
      })
    })
  }
  
  showResults() {
    this.resultsTarget.classList.remove('hidden')
    this.visible = true
    
    // Add click outside listener
    setTimeout(() => {
      document.addEventListener('click', this.handleClickOutside)
    }, 10)
  }
  
  hideResults() {
    this.resultsTarget.classList.add('hidden')
    this.visible = false
    document.removeEventListener('click', this.handleClickOutside)
  }
  
  handleClickOutside = (event) => {
    if (this.visible && !this.element.contains(event.target)) {
      this.hideResults()
    }
  }
  
  disconnect() {
    document.removeEventListener('click', this.handleClickOutside)
    clearTimeout(this.debounceTimer)
  }
}import { Controller } from "@hotwired/stimulus"

/**
 * Autocomplete Controller
 * 
 * Handles search input autocomplete functionality
 */
export default class extends Controller {
  static targets = ["results"]
  
  connect() {
    this.resultsVisible = false
    this.searchTimeout = null
  }
  
  search(event) {
    const query = event.target.value.trim()
    
    // Clear any pending search
    if (this.searchTimeout) {
      clearTimeout(this.searchTimeout)
    }
    
    // Hide results if query is empty
    if (query.length < 2) {
      this.hideResults()
      return
    }
    
    // Debounce the search
    this.searchTimeout = setTimeout(() => {
      this.fetchResults(query)
    }, 300)
  }
  
  fetchResults(query) {
    // In a real app, this would fetch from an API endpoint
    fetch(`/search/autocomplete?term=${encodeURIComponent(query)}`, {
      headers: {
        'Accept': 'application/json',
        'X-Requested-With': 'XMLHttpRequest'
      }
    })
    .then(response => response.json())
    .then(data => {
      this.displayResults(data)
    })
    .catch(error => {
      console.error('Error fetching autocomplete results:', error)
    })
  }
  
  displayResults(data) {
    if (!this.hasResultsTarget) return
    
    if (data.length === 0) {
      this.hideResults()
      return
    }
    
    // Build results HTML
    const resultsHtml = data.map(item => {
      return `
        <a href="${item.url}" class="block p-2 hover:bg-gray-100 dark:hover:bg-gray-700">
          <div class="text-sm font-medium">${item.title}</div>
          <div class="text-xs text-gray-500">${item.type}</div>
        </a>
      `
    }).join('')
    
    // Update and show results
    this.resultsTarget.innerHTML = resultsHtml
    this.showResults()
  }
  
  showResults() {
    if (!this.hasResultsTarget) return
    
    this.resultsTarget.classList.remove('hidden')
    this.resultsVisible = true
  }
  
  hideResults() {
    if (!this.hasResultsTarget) return
    
    this.resultsTarget.classList.add('hidden')
    this.resultsVisible = false
  }
  
  handleShortcut(event) {
    // Handle keyboard shortcuts
    if (event.key === '/' && (event.ctrlKey || event.metaKey)) {
      event.preventDefault()
      event.target.focus()
    }
    
    // Handle escape key to close results
    if (event.key === 'Escape' && this.resultsVisible) {
      this.hideResults()
    }
    
    // Handle arrow keys for navigation
    if (this.resultsVisible && (event.key === 'ArrowDown' || event.key === 'ArrowUp')) {
      event.preventDefault()
      this.navigateResults(event.key === 'ArrowDown' ? 1 : -1)
    }
  }
  
  navigateResults(direction) {
    if (!this.hasResultsTarget) return
    
    const links = this.resultsTarget.querySelectorAll('a')
    if (links.length === 0) return
    
    // Find currently focused item
    const focused = this.resultsTarget.querySelector('a:focus')
    let index = Array.from(links).indexOf(focused)
    
    // Calculate new index
    if (index === -1) {
      index = direction > 0 ? 0 : links.length - 1
    } else {
      index = (index + direction + links.length) % links.length
    }
    
    // Focus the new item
    links[index].focus()
  }
}
