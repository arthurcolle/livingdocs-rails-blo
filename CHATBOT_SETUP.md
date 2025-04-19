# Chatbot UI Installation Guide

This guide will help you install and set up the React-based Chatbot UI in your Rails application.

## Installation Steps

1. Install the new gems:
   ```
   bundle install
   ```

2. Install Tailwind CSS:
   ```
   rails tailwindcss:install
   ```

3. Install React-Rails:
   ```
   rails generate react:install
   ```

4. Setup the React components directory:
   ```
   rails generate react:component_directory
   ```

5. Install npm and required packages (if you don't have npm installed):
   ```
   # Install Node.js and npm
   brew install node

   # Initialize package.json
   npm init -y

   # Install React packages
   npm install react react-dom lucide-react
   ```

6. Restart your Rails server:
   ```
   rails server
   ```

7. Visit the chatbot UI:
   ```
   http://localhost:3000/chat
   ```

## Troubleshooting

If you encounter any issues:

1. Make sure all gems are installed
2. Check browser console for JavaScript errors
3. Ensure Webpacker is correctly configured (if you're using Webpacker)
4. Check if Tailwind CSS is properly installed

## Advanced Integration

For full integration with the lucide-react icons:

1. Set up jsbundling-rails:
   ```
   bundle add jsbundling-rails
   rails javascript:install:esbuild
   ```

2. Update your build script to properly bundle the React components