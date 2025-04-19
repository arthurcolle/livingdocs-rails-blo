// Posts JavaScript functionality

// Wait for the DOM to be fully loaded
document.addEventListener('DOMContentLoaded', function() {
  // Add fade-in effect to posts
  const posts = document.querySelectorAll('.post');
  
  posts.forEach(function(post, index) {
    // Add animation delay based on index
    const delay = index * 100;
    post.style.opacity = '0';
    post.style.transform = 'translateY(20px)';
    post.style.transition = `opacity 0.5s ease ${delay}ms, transform 0.5s ease ${delay}ms`;
    
    // Trigger animation after a small delay
    setTimeout(function() {
      post.style.opacity = '1';
      post.style.transform = 'translateY(0)';
    }, 100);
  });
  
  // Enhance form interactions
  const formInputs = document.querySelectorAll('.form-input');
  
  formInputs.forEach(function(input) {
    // Add focus styles
    input.addEventListener('focus', function() {
      this.parentNode.classList.add('input-focused');
    });
    
    input.addEventListener('blur', function() {
      this.parentNode.classList.remove('input-focused');
    });
  });
  
  // Enhance form submission with loading state
  const postForm = document.querySelector('.post-form');
  
  if (postForm) {
    postForm.addEventListener('submit', function() {
      const submitButton = this.querySelector('input[type="submit"]');
      
      if (submitButton) {
        submitButton.value = 'Saving...';
        submitButton.disabled = true;
      }
    });
  }
  
  // Initialize navbar interactive elements
  initializeNavbar();
});

// Function to initialize navbar interactive elements
function initializeNavbar() {
  // Make nav group headers clickable
  const navGroupHeaders = document.querySelectorAll('.nav-group-header');
  
  navGroupHeaders.forEach(function(header) {
    header.addEventListener('click', function(e) {
      e.stopPropagation(); // Prevent click from bubbling to parent elements
      const navGroup = this.closest('.nav-group');
      navGroup.classList.toggle('expanded');
      
      const toggleIcon = this.querySelector('.toggle-icon');
      if (toggleIcon) {
        toggleIcon.classList.toggle('fa-chevron-down');
        toggleIcon.classList.toggle('fa-chevron-up');
      }
    });
  });
  
  // Auto-expand group with active link
  const activeLink = document.querySelector('.nav-link.active');
  if (activeLink) {
    const parentGroup = activeLink.closest('.nav-group');
    if (parentGroup) {
      parentGroup.classList.add('expanded');
      const toggleIcon = parentGroup.querySelector('.toggle-icon');
      if (toggleIcon) {
        toggleIcon.classList.remove('fa-chevron-down');
        toggleIcon.classList.add('fa-chevron-up');
      }
    }
  }
  
  // Mobile menu toggle
  const sidebarHeader = document.querySelector('.sidebar-header');
  const sidebar = document.querySelector('.sidebar');
  
  if (sidebarHeader) {
    sidebarHeader.addEventListener('click', function(e) {
      // Only toggle if clicking on the header but not on theme toggle button
      if (window.innerWidth <= 768 && !e.target.classList.contains('theme-toggle') && !e.target.closest('.theme-toggle')) {
        sidebar.classList.toggle('mobile-expanded');
      }
    });
  }
}