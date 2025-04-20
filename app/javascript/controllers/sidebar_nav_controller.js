import { Controller } from "@hotwired/stimulus"

/**
 * Sidebar Navigation Controller
 *
 * Handles sidebar navigation group expansion/collapse.
 */
export default class extends Controller {
  connect() {
    console.log("SidebarNavController connected", this.element);
    // Initialize nav groups based on current page
    this.initializeActiveGroups()
  }

  /**
   * Toggles the visibility of the navigation group items when the header is clicked.
   * Triggered by data-action="click->sidebar-nav#toggle" on the nav-group-header.
   * @param {Event} event - The click event.
   */
  toggle(event) {
    console.log("SidebarNavController toggle triggered by:", event.currentTarget, event);
    // event.currentTarget refers to the element with the data-action attribute
    const navGroupHeader = event.currentTarget
    const navGroup = navGroupHeader.closest('.nav-group')
    const navGroupItems = navGroup?.querySelector('.nav-group-items')
    const toggleIcon = navGroupHeader.querySelector('.toggle-icon')

    if (!navGroup || !navGroupItems) {
      console.warn("Could not find nav group or items for", navGroupHeader)
      return
    }

    // Toggle visibility
    const isHidden = navGroupItems.classList.contains('hidden')
    console.log(`Toggling group items visibility. Currently hidden: ${isHidden}`);
    navGroupItems.classList.toggle('hidden')

    // Update ARIA attributes
    navGroupHeader.setAttribute('aria-expanded', String(!isHidden)) // Use String() for attribute values
    navGroupItems.setAttribute('aria-hidden', String(isHidden))    // Use String() for attribute values

    // Rotate icon
    if (toggleIcon) {
      // Ensure transform class is present if it's not already
      if (!toggleIcon.classList.contains('transform')) {
        toggleIcon.classList.add('transform');
      }
      // Toggle the rotation class
      toggleIcon.classList.toggle('rotate-180', !isHidden) // Add rotate-180 if expanding, remove if collapsing
      console.log(`Toggled icon rotation. Is expanded: ${!isHidden}`);
    }
  }

  /**
   * Expands the navigation group containing the currently active link on page load.
   */
  initializeActiveGroups() {
    console.log("SidebarNavController initializing active groups");
    // Find the active link
    const activeLink = this.element.querySelector('.nav-link.active')
    if (!activeLink) {
      console.log("No active link found.");
      return;
    }
    console.log("Active link found:", activeLink);

    // Find its parent nav group
    const navGroup = activeLink.closest('.nav-group')
    if (!navGroup) {
      console.log("No parent nav group found for active link.");
      return;
    }
    console.log("Parent nav group found:", navGroup);

    // Expand the group
    const navGroupHeader = navGroup.querySelector('.nav-group-header')
    const navGroupItems = navGroup.querySelector('.nav-group-items')
    const toggleIcon = navGroupHeader?.querySelector('.toggle-icon')

    if (navGroupHeader && navGroupItems && navGroupItems.classList.contains('hidden')) {
      console.log("Expanding active group:", navGroupHeader);
      navGroupItems.classList.remove('hidden')
      navGroupHeader.setAttribute('aria-expanded', 'true')
      navGroupItems.setAttribute('aria-hidden', 'false')

      if (toggleIcon) {
        toggleIcon.classList.add('transform', 'rotate-180')
        console.log("Rotated icon for active group.");
      }
    } else {
      console.log("Active group already expanded or elements missing.");
    }
  }
}
