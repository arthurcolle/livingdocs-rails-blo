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
    // Nothing needed on connect - theme is set server-side
  }
  
  toggle(event) {
    event.preventDefault()
    
    const html = document.documentElement
    const newTheme = html.classList.contains('dark') ? 'light' : 'dark'
    
    // Update class
    html.classList.remove('dark', 'light')
    html.classList.add(newTheme)
    
    // Store in cookie for server-side rendering
    this.setCookie('theme', newTheme, 365)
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
