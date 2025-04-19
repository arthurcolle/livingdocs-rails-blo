import { Controller } from "@hotwired/stimulus"

/**
 * Collapsible Controller
 * 
 * Handles expanding and collapsing sections with proper ARIA attributes
 */
export default class extends Controller {
  static targets = ["content"]
  
  connect() {
    // Set initial state based on aria-expanded attribute
    const button = this.element.querySelector('[aria-expanded]')
    if (button && button.getAttribute('aria-expanded') === 'true') {
      this.expand()
    }
  }
  
  toggle(event) {
    event.preventDefault()
    
    const button = event.currentTarget
    const expanded = button.getAttribute('aria-expanded') === 'true'
    
    if (expanded) {
      this.collapse(button)
    } else {
      this.expand(button)
    }
  }
  
  expand(button = this.element.querySelector('[aria-expanded]')) {
    if (!button) return
    
    button.setAttribute('aria-expanded', 'true')
    
    // Find the content element
    const contentId = button.getAttribute('aria-controls')
    const content = contentId ? document.getElementById(contentId) : this.contentTarget
    
    // Show the content
    content.classList.remove('hidden')
    content.setAttribute('aria-hidden', 'false')
    
    // Rotate the icon
    const icon = button.querySelector('.toggle-icon')
    if (icon) {
      icon.classList.add('transform', 'rotate-180')
    }
  }
  
  collapse(button = this.element.querySelector('[aria-expanded]')) {
    if (!button) return
    
    button.setAttribute('aria-expanded', 'false')
    
    // Find the content element
    const contentId = button.getAttribute('aria-controls')
    const content = contentId ? document.getElementById(contentId) : this.contentTarget
    
    // Hide the content
    content.classList.add('hidden')
    content.setAttribute('aria-hidden', 'true')
    
    // Reset the icon
    const icon = button.querySelector('.toggle-icon')
    if (icon) {
      icon.classList.remove('transform', 'rotate-180')
    }
  }
}
