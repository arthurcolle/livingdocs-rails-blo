import { Controller } from "@hotwired/stimulus"

/**
 * Theme Toggle Controller
 * 
 * Handles switching between light and dark themes
 * Persists preference in cookies for server-side rendering
 */
export default class extends Controller {
  static targets = ["button"]
  
  connect() {
    console.log("Theme toggle controller connected")
    // Nothing needed on connect - theme is set server-side
  }
  
  toggle(event) {
    event.preventDefault()
    
    const html = document.documentElement
    const newTheme = html.classList.contains('dark') ? 'light' : 'dark'
    
    // Update class
    html.classList.remove('dark', 'light')
    html.classList.add(newTheme)
    
    // Update button text/icon if needed
    if (this.hasButtonTarget) {
      const isDark = newTheme === 'dark'
      this.buttonTarget.setAttribute('aria-label', isDark ? 'Switch to light mode' : 'Switch to dark mode')
      
      // Update icon if it exists
      const lightIcon = this.buttonTarget.querySelector('.light-icon')
      const darkIcon = this.buttonTarget.querySelector('.dark-icon')
      
      if (lightIcon && darkIcon) {
        lightIcon.classList.toggle('hidden', isDark)
        darkIcon.classList.toggle('hidden', !isDark)
      }
    }
    
    // Store in cookie for server-side rendering
    this.setCookie('theme', newTheme, 365)
    
    // Dispatch event for other components that might need to react to theme change
    document.dispatchEvent(new CustomEvent('theme-changed', { 
      detail: { theme: newTheme }
    }))
  }
  
  setCookie(name, value, days) {
    let expires = ""
    if (days) {
      const date = new Date()
      date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000))
      expires = "; expires=" + date.toUTCString()
    }
    document.cookie = name + "=" + (value || "") + expires + "; path=/"
  }
}
