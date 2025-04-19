// Configure React Rails
//= require react
//= require react_ujs
//= require components

// Import React components
import React from 'react';
import ReactDOM from 'react-dom';
import ChatbotUI from './components/ChatbotUI';

// Expose React components to React Rails
window.React = React;
window.ReactDOM = ReactDOM;
window.Components = {
  ChatbotUI
};