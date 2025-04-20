import { Controller } from "@hotwired/stimulus"

/**
 * Autocomplete Controller
 * 
 * Handles search input autocomplete functionality
 */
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
            <svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
              <path fill-rule="evenodd" d="M8 4a4 4 0 100 8 4 4 0 000-8zM2 8a6 6 0 1110.89 3.476l4.817 4.817a1 1 0 01-1.414 1.414l-4.816-4.816A6 6 0 012 8z" clip-rule="evenodd" />
            </svg>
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
      Team: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path d="M13 6a3 3 0 11-6 0 3 3 0 016 0zM18 8a2 2 0 11-4 0 2 2 0 014 0zM14 15a4 4 0 00-8 0v3h8v-3zM6 8a2 2 0 11-4 0 2 2 0 014 0zM16 18v-3a5.972 5.972 0 00-.75-2.906A3.005 3.005 0 0119 15v3h-3zM4.75 12.094A5.973 5.973 0 004 15v3H1v-3a3 3 0 013.75-2.906z" /></svg>',
      Project: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path d="M7 3a1 1 0 000 2h6a1 1 0 100-2H7zM4 7a1 1 0 011-1h10a1 1 0 110 2H5a1 1 0 01-1-1zM2 11a2 2 0 012-2h12a2 2 0 012 2v4a2 2 0 01-2 2H4a2 2 0 01-2-2v-4z" /></svg>',
      LlmModel: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M3 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1zm0 4a1 1 0 011-1h12a1 1 0 110 2H4a1 1 0 01-1-1z" clip-rule="evenodd" /></svg>',
      Organization: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M4 4a2 2 0 012-2h8a2 2 0 012 2v12a1 1 0 110 2h-3a1 1 0 01-1-1v-2a1 1 0 00-1-1H9a1 1 0 00-1 1v2a1 1 0 01-1 1H4a1 1 0 110-2V4zm3 1h2v2H7V5zm2 4H7v2h2V9zm2-4h2v2h-2V5zm2 4h-2v2h2V9z" clip-rule="evenodd" /></svg>',
      Agent: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 9a3 3 0 100-6 3 3 0 000 6zm-7 9a7 7 0 1114 0H3z" clip-rule="evenodd" /></svg>',
      Prompt: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M18 5v8a2 2 0 01-2 2h-5l-5 4v-4H4a2 2 0 01-2-2V5a2 2 0 012-2h12a2 2 0 012 2zM7 8H5v2h2V8zm2 0h2v2H9V8zm6 0h-2v2h2V8z" clip-rule="evenodd" /></svg>',
      KnowledgeBase: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path d="M9 4.804A7.968 7.968 0 005.5 4c-1.255 0-2.443.29-3.5.804v10A7.969 7.969 0 015.5 14c1.669 0 3.218.51 4.5 1.385A7.962 7.962 0 0114.5 14c1.255 0 2.443.29 3.5.804v-10A7.968 7.968 0 0014.5 4c-1.255 0-2.443.29-3.5.804V12a1 1 0 11-2 0V4.804z" /></svg>',
      Article: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M4 4a2 2 0 012-2h4.586A2 2 0 0112 2.586L15.414 6A2 2 0 0116 7.414V16a2 2 0 01-2 2H6a2 2 0 01-2-2V4zm2 6a1 1 0 011-1h6a1 1 0 110 2H7a1 1 0 01-1-1zm1 3a1 1 0 100 2h6a1 1 0 100-2H7z" clip-rule="evenodd" /></svg>',
      User: '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 9a3 3 0 100-6 3 3 0 000 6zm-7 9a7 7 0 1114 0H3z" clip-rule="evenodd" /></svg>'
    }
    
    return icons[type] || '<svg class="h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M4 4a2 2 0 012-2h4.586A2 2 0 0112 2.586L15.414 6A2 2 0 0116 7.414V16a2 2 0 01-2 2H6a2 2 0 01-2-2V4z" clip-rule="evenodd" /></svg>'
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
    
    // Position the results dropdown properly
    const searchForm = document.querySelector('.search-form')
    if (searchForm) {
      const formRect = searchForm.getBoundingClientRect()
      this.resultsTarget.style.width = `${formRect.width}px`
    }
    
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
  
  handleShortcut(event) {
    // Handle keyboard shortcuts
    if (event.key === '/' && (event.ctrlKey || event.metaKey)) {
      event.preventDefault()
      event.target.focus()
    }
    
    // Handle escape key to close results
    if (event.key === 'Escape' && this.visible) {
      this.hideResults()
    }
    
    // Handle arrow keys for navigation
    if (this.visible && (event.key === 'ArrowDown' || event.key === 'ArrowUp')) {
      event.preventDefault()
      this.navigateResults(event.key === 'ArrowDown' ? 1 : -1)
    }
    
    // Handle enter key to select result
    if (this.visible && event.key === 'Enter') {
      const focused = this.resultsTarget.querySelector('a:focus')
      if (focused) {
        event.preventDefault()
        focused.click()
      }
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
  
  disconnect() {
    document.removeEventListener('click', this.handleClickOutside)
    clearTimeout(this.debounceTimer)
  }
}
