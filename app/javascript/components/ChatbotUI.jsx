import React, { useState } from 'react';
// Note: Icons will need to be installed via npm after setting up jsbundling or esbuild
// For Rails integration, we'll modify this to work with react-rails

const ChatbotUI = () => {
  const [sidebarOpen, setSidebarOpen] = useState(true);
  const [activeSection, setActiveSection] = useState('Conversations');
  const [messages, setMessages] = useState([
    { id: 1, content: "Hello! How can I help you today?", sender: "bot" }
  ]);
  const [inputValue, setInputValue] = useState('');
  const [isLoading, setIsLoading] = useState(false);

  const toggleSidebar = () => {
    setSidebarOpen(!sidebarOpen);
  };

  const handleSend = () => {
    if (inputValue.trim() === '') return;
    
    // Add user message
    setMessages([...messages, { id: messages.length + 1, content: inputValue, sender: "user" }]);
    setInputValue('');
    
    // Simulate bot response
    setIsLoading(true);
    setTimeout(() => {
      setMessages(prev => [...prev, { 
        id: prev.length + 1, 
        content: "I'm a bot response to your message. This is just a placeholder example.", 
        sender: "bot" 
      }]);
      setIsLoading(false);
    }, 1000);
  };

  const handleKeyDown = (e) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      handleSend();
    }
  };

  // For now, we'll use placeholder icons until we integrate lucide-react
  const sidebarSections = [
    { id: 'Conversations', icon: '📋' },
    { id: 'Prompts', icon: '✨' },
    { id: 'Agents', icon: '👥' },
    { id: 'Projects', icon: '📁' },
    { id: 'Collections', icon: '📚' },
    { id: 'Datasets', icon: '🗃️' },
    { id: 'Media Library', icon: '🎬' }
  ];

  return (
    <div className="flex h-screen bg-gray-50 text-gray-900 overflow-hidden">
      {/* Sidebar */}
      <div className={`bg-white border-r border-gray-200 transition-all duration-300 flex flex-col ${sidebarOpen ? 'w-64' : 'w-16'}`}>
        <div className="p-4 border-b border-gray-200 flex items-center justify-between">
          {sidebarOpen && <h1 className="font-semibold text-lg">Dashboard</h1>}
          <button 
            onClick={toggleSidebar} 
            className="p-2 rounded-md hover:bg-gray-100"
          >
            ☰
          </button>
        </div>
        
        <div className="flex-1 overflow-y-auto">
          <nav className="p-2">
            {sidebarSections.map((section) => (
              <button
                key={section.id}
                onClick={() => setActiveSection(section.id)}
                className={`w-full flex items-center px-3 py-2 my-1 rounded-md text-sm ${
                  activeSection === section.id 
                    ? 'bg-gray-100 text-gray-900 font-medium' 
                    : 'text-gray-600 hover:bg-gray-50'
                }`}
              >
                <span className="mr-3">{section.icon}</span>
                {sidebarOpen && <span>{section.id}</span>}
              </button>
            ))}
          </nav>
        </div>
        
        <div className="p-4 border-t border-gray-200">
          <button className="flex items-center text-gray-600 hover:text-gray-900">
            ⚙️
            {sidebarOpen && <span className="ml-3">Settings</span>}
          </button>
        </div>
      </div>
      
      {/* Main Content */}
      <div className="flex-1 flex flex-col overflow-hidden">
        {/* Header */}
        <header className="bg-white border-b border-gray-200 p-4 flex items-center justify-between">
          <div className="flex items-center w-full max-w-md">
            <div className="relative w-full">
              <input
                type="text"
                placeholder="Search..."
                className="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
              <span className="absolute left-3 top-2.5 text-gray-400">🔍</span>
            </div>
          </div>
          
          <button className="ml-4 bg-blue-600 text-white px-4 py-2 rounded-md flex items-center hover:bg-blue-700">
            <span>+</span>
            <span className="ml-2">New Chat</span>
          </button>
        </header>
        
        {/* Chat Area */}
        <div className="flex-1 overflow-y-auto p-4 bg-gray-50">
          <div className="max-w-3xl mx-auto">
            {messages.map((message) => (
              <div
                key={message.id}
                className={`mb-4 p-4 rounded-lg max-w-md ${
                  message.sender === 'user' 
                    ? 'bg-blue-600 text-white ml-auto' 
                    : 'bg-white text-gray-800 border border-gray-200'
                }`}
              >
                {message.content}
              </div>
            ))}
            {isLoading && (
              <div className="flex items-center p-4 rounded-lg max-w-md bg-white text-gray-800 border border-gray-200">
                <span className="mr-2 animate-spin">⏳</span>
                <p>AI is thinking...</p>
              </div>
            )}
          </div>
        </div>
        
        {/* Input Area */}
        <div className="bg-white border-t border-gray-200 p-4">
          <div className="max-w-3xl mx-auto">
            <div className="relative">
              <textarea
                value={inputValue}
                onChange={(e) => setInputValue(e.target.value)}
                onKeyDown={handleKeyDown}
                placeholder="Type your message..."
                className="w-full pl-4 pr-12 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 resize-none"
                rows={3}
              />
              <button
                onClick={handleSend}
                className="absolute right-3 bottom-3 p-2 rounded-full bg-blue-600 text-white hover:bg-blue-700 disabled:bg-blue-300"
                disabled={inputValue.trim() === '' || isLoading}
              >
                ➤
              </button>
            </div>
            <p className="mt-2 text-xs text-gray-500 text-center">
              AI may produce inaccurate information about people, places, or facts.
            </p>
          </div>
        </div>
      </div>
    </div>
  );
};

export default ChatbotUI;