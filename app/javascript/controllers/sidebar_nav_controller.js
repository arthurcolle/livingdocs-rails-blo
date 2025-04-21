import { Controller } from "@hotwired/stimulus"

/**
 * Sidebar Navigation Controller
 *
 * Handles sidebar navigation group expansion/collapse.
 */
export default class extends Controller {
  static targets = ["navGroup", "navGroupItems", "toggleIcon"]
  
  connect() {
    console.log("SidebarNav controller connected")
    // Initialize nav groups based on current page
    this.initializeActiveGroups()
  }

  /**
   * Toggles the visibility of the navigation group items when the header is clicked.
   * Triggered by data-action="click->sidebar-nav#toggle" on the nav-group-header.
   * @param {Event} event - The click event.
   */
  toggle(event) {
    // Toggle expansion of the navigation group
    const navGroupHeader = event.currentTarget
    const navGroup = navGroupHeader.closest('.nav-group')
    const navGroupItems = navGroup?.querySelector('.nav-group-items')

    if (!navGroup || !navGroupItems) {
      return
    }

    // Toggle 'expanded' class for CSS-based expand/collapse
    const isExpanded = navGroup.classList.toggle('expanded')

    // Update ARIA attributes
    navGroupHeader.setAttribute('aria-expanded', String(isExpanded))
    navGroupItems.setAttribute('aria-hidden', String(!isExpanded))
  }

  /**
   * Expands the navigation group containing the currently active link on page load.
   */
  initializeActiveGroups() {
    // Expand the group containing the currently active link on page load
    const activeLink = this.element.querySelector('.nav-link.active')
    if (!activeLink) return

    const navGroup = activeLink.closest('.nav-group')
    if (!navGroup) return

    const navGroupHeader = navGroup.querySelector('.nav-group-header')
    const navGroupItems = navGroup.querySelector('.nav-group-items')
    if (!navGroupHeader || !navGroupItems) return

    // Add 'expanded' class to show items
    navGroup.classList.add('expanded')
    navGroupHeader.setAttribute('aria-expanded', 'true')
    navGroupItems.setAttribute('aria-hidden', 'false')
  }
}
