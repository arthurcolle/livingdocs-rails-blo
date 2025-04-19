import { Controller } from "@hotwired/stimulus"

/**
 * Sidebar Navigation Controller
 * 
 * Handles sidebar navigation interactions
 */
export default class extends Controller {
  connect() {
    // Set up event delegation for nav groups
    this.element.addEventListener('click', this.handleNavClick.bind(this))
    
    // Initialize nav groups based on current page
    this.initializeActiveGroups()
  }
  
  handleNavClick(event) {
    // Only handle clicks on nav group headers that don't have a collapsible controller
    const navGroupHeader = event.target.closest('.nav-group-header:not([data-action*="collapsible#toggle"])')
    if (!navGroupHeader) return
    
    event.preventDefault()
    
    const navGroup = navGroupHeader.closest('.nav-group')
    const navGroupItems = navGroup.querySelector('.nav-group-items')
    const toggleIcon = navGroupHeader.querySelector('.toggle-icon')
    
    if (!navGroupItems) return
    
    // Toggle visibility
    const isHidden = navGroupItems.classList.contains('hidden')
    navGroupItems.classList.toggle('hidden')
    
    // Update ARIA attributes
    navGroupHeader.setAttribute('aria-expanded', isHidden)
    navGroupItems.setAttribute('aria-hidden', !isHidden)
    
    // Rotate icon
    if (toggleIcon) {
      toggleIcon.classList.toggle('transform')
      toggleIcon.classList.toggle('rotate-180')
    }
  }
  
  initializeActiveGroups() {
    // Find the active link
    const activeLink = this.element.querySelector('.nav-link.active')
    if (!activeLink) return
    
    // Find its parent nav group
    const navGroup = activeLink.closest('.nav-group')
    if (!navGroup) return
    
    // Expand the group
    const navGroupHeader = navGroup.querySelector('.nav-group-header')
    const navGroupItems = navGroup.querySelector('.nav-group-items')
    const toggleIcon = navGroupHeader?.querySelector('.toggle-icon')
    
    if (navGroupHeader && navGroupItems) {
      navGroupItems.classList.remove('hidden')
      navGroupHeader.setAttribute('aria-expanded', true)
      navGroupItems.setAttribute('aria-hidden', false)
      
      if (toggleIcon) {
        toggleIcon.classList.add('transform', 'rotate-180')
      }
    }
  }
}
