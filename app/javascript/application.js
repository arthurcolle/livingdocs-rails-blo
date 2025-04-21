import "@hotwired/turbo-rails";
import "./controllers";

// Import UI components
import SearchInterface from "./components/SearchInterface";

// Initialize components
document.addEventListener("turbo:load", () => {
  // Initialize the search interface
  SearchInterface.connect();
  
  // Dark mode toggle
  const html = document.documentElement;
  const themeToggleButtons = document.querySelectorAll('[data-controller="theme-toggle"]');
  
  themeToggleButtons.forEach(button => {
    button.addEventListener('click', () => {
      // Toggle dark mode class
      if (html.classList.contains('dark')) {
        html.classList.remove('dark');
        localStorage.setItem('theme', 'light');
      } else {
        html.classList.add('dark');
        localStorage.setItem('theme', 'dark');
      }
    });
  });
  
  // Initialize theme based on user preference
  const userTheme = localStorage.getItem('theme');
  const systemPrefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
  
  if (userTheme === 'dark' || (!userTheme && systemPrefersDark)) {
    html.classList.add('dark');
  } else {
    html.classList.remove('dark');
  }
  
  // Initialize collapsible sections
  const collapsibleHeaders = document.querySelectorAll('[data-controller="collapsible"]');
  collapsibleHeaders.forEach(header => {
    header.addEventListener('click', () => {
      const section = header.parentElement;
      section.classList.toggle('expanded');
      
      const isExpanded = section.classList.contains('expanded');
      header.setAttribute('aria-expanded', isExpanded);
      
      const targetId = header.getAttribute('aria-controls');
      const target = document.getElementById(targetId);
      
      if (target) {
        if (isExpanded) {
          target.classList.remove('hidden');
        } else {
          target.classList.add('hidden');
        }
      }
    });
  });
});