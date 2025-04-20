import { Controller } from "@hotwired/stimulus"

/**
 * Sidebar Navigation Controller
 *
 * Handles sidebar navigation group expansion/collapse.
 */
export default class extends Controller {
  static targets = ["navGroup", "navGroupItems", "toggleIcon"]
  
  connect() {
    // Initialize nav groups based on current page
    this.initializeActiveGroups()
  }

  /**
   * Toggles the visibility of the navigation group items when the header is clicked.
   * Triggered by data-action="click->sidebar-nav#toggle" on the nav-group-header.
   * @param {Event} event - The click event.
   */
  toggle(event) {
    // event.currentTarget refers to the element with the data-action attribute
    const navGroupHeader = event.currentTarget
    const navGroup = navGroupHeader.closest('[data-sidebar-nav-target="navGroup"]')
    const navGroupItems = navGroup?.querySelector('[data-sidebar-nav-target="navGroupItems"]')
    const toggleIcon = navGroupHeader.querySelector('[data-sidebar-nav-target="toggleIcon"]')

    if (!navGroup || !navGroupItems) {
      return
    }

    // Toggle visibility
    const isHidden = navGroupItems.classList.contains('hidden')
    navGroupItems.classList.toggle('hidden')

    // Update ARIA attributes
    navGroupHeader.setAttribute('aria-expanded', String(isHidden)) // Use String() for attribute values
    navGroupItems.setAttribute('aria-hidden', String(!isHidden))   // Use String() for attribute values

    // Rotate icon
    if (toggleIcon) {
      // Ensure transform class is present if it's not already
      if (!toggleIcon.classList.contains('transform')) {
        toggleIcon.classList.add('transform');
      }
      // Toggle the rotation class
      toggleIcon.classList.toggle('rotate-180', isHidden) // Add rotate-180 if expanding, remove if collapsing
    }
  }

  /**
   * Expands the navigation group containing the currently active link on page load.
   */
  initializeActiveGroups() {
    // Find the active link
    const activeLink = this.element.querySelector('.nav-link.active')
    if (!activeLink) {
      return;
    }

    // Find its parent nav group
    const navGroup = activeLink.closest('[data-sidebar-nav-target="navGroup"]')
    if (!navGroup) {
      return;
    }

    // Expand the group
    const navGroupHeader = navGroup.querySelector('[aria-controls]')
    const navGroupItems = navGroup.querySelector('[data-sidebar-nav-target="navGroupItems"]')
    const toggleIcon = navGroupHeader?.querySelector('[data-sidebar-nav-target="toggleIcon"]')

    if (navGroupHeader && navGroupItems && navGroupItems.classList.contains('hidden')) {
      navGroupItems.classList.remove('hidden')
      navGroupHeader.setAttribute('aria-expanded', 'true')
      navGroupItems.setAttribute('aria-hidden', 'false')

      if (toggleIcon) {
        toggleIcon.classList.add('transform', 'rotate-180')
      }
    }
  }
}
