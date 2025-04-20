import React, { useState, useEffect } from 'react'; // Import useEffect
// Note: Icons will need to be installed via npm after setting up jsbundling or esbuild
// For Rails integration, we'll modify this to work with react-rails

// Placeholder icons - replace with actual icons from a library like lucide-react
const ChevronRight = () => <span>&gt;</span>; // Icon for collapsed state
const ChevronDown = () => <span>v</span>;   // Icon for expanded state

const ChatbotUI = () => {
  const [sidebarOpen, setSidebarOpen] = useState(true);
  const [activeSection, setActiveSection] = useState('Chat'); // Default to a leaf node if possible
  const [expandedSections, setExpandedSections] = useState({}); // State to track expanded sections
  const [messages, setMessages] = useState([
    { id: 1, content: "Hello! How can I help you today?", sender: "bot" }
  ]);
  const [inputValue, setInputValue] = useState('');
  const [isLoading, setIsLoading] = useState(false);

  // Log when component mounts
  useEffect(() => {
    console.log("ChatbotUI component mounted");
  }, []); // Empty dependency array ensures this runs only once on mount

  const toggleSidebar = () => {
    console.log("Toggling sidebar. Current state:", sidebarOpen);
    setSidebarOpen(!sidebarOpen);
  };

  const handleSend = () => {
    console.log("handleSend triggered. Input value:", inputValue);
    if (inputValue.trim() === '') {
      console.log("Input is empty, not sending.");
      return;
    }

    // Add user message
    const newUserMessage = { id: messages.length + 1, content: inputValue, sender: "user" };
    console.log("Adding user message:", newUserMessage);
    setMessages([...messages, newUserMessage]);
    setInputValue('');

    // Simulate bot response
    console.log("Simulating bot response...");
    setIsLoading(true);
    setTimeout(() => {
      const botResponse = {
        id: messages.length + 2, // Adjust ID based on potential state updates
        content: "I'm a bot response to your message. This is just a placeholder example.",
        sender: "bot"
      };
      console.log("Adding bot response:", botResponse);
      setMessages(prev => [...prev, botResponse]);
      setIsLoading(false);
      console.log("Bot response finished.");
    }, 1000);
  };

  const handleKeyDown = (e) => {
    console.log("handleKeyDown triggered. Key:", e.key, "Shift pressed:", e.shiftKey);
    if (e.key === 'Enter' && !e.shiftKey) {
      console.log("Enter pressed without Shift, preventing default and sending message.");
      e.preventDefault();
      handleSend();
    }
  };

  // Hierarchical sidebar structure
  const sidebarSections = [
    { id: 'Conversations', icon: '📋', children: [
        { id: 'Chat', icon: '💬' },
        { id: 'History', icon: '📜' },
      ]
    },
    { id: 'Prompts', icon: '✨' },
    { id: 'Agents', icon: '👥' },
    { id: 'Knowledge', icon: '🧠', children: [
        { id: 'Collections', icon: '📚' },
        { id: 'Datasets', icon: '🗃️' },
        { id: 'Media Library', icon: '🎬' }
      ]
    },
    { id: 'Projects', icon: '📁' },
  ];

  const handleSectionClick = (sectionId, hasChildren) => {
    console.log(`handleSectionClick triggered. Section ID: ${sectionId}, Has Children: ${hasChildren}`);
    if (hasChildren) {
      // Toggle expansion state for parent items
      console.log(`Toggling expansion for section: ${sectionId}`);
      setExpandedSections(prev => {
        const newState = {
          ...prev,
          [sectionId]: !prev[sectionId] // Toggle boolean value (undefined becomes true)
        };
        console.log("New expandedSections state:", newState);
        return newState;
      });
    } else {
      // Set active section for leaf items
      console.log(`Setting active section to: ${sectionId}`);
      setActiveSection(sectionId);
      // Optional: Collapse other expanded sections if needed
      // setExpandedSections({}); // Uncomment to collapse others when a leaf is clicked
    }
  };

  // Recursive function to render sidebar items
  const renderSidebarItem = (item, level = 0) => {
    const hasChildren = item.children && item.children.length > 0;
    // Use !! to ensure isExpanded is always a boolean (true/false)
    const isExpanded = !!expandedSections[item.id];
    const isActive = activeSection === item.id;

    // console.log(`Rendering sidebar item: ${item.id}, Level: ${level}, Expanded: ${isExpanded}, Active: ${isActive}`); // Can be noisy

    return (
      <React.Fragment key={item.id}>
        <button
          onClick={() => handleSectionClick(item.id, hasChildren)}
          style={{ paddingLeft: `${0.75 + level * 1}rem` }} // Indentation for levels
          className={`w-full flex items-center justify-between px-3 py-2 my-1 rounded-md text-sm ${
            isActive && !hasChildren
              ? 'bg-gray-100 text-gray-900 font-medium'
              : 'text-gray-600 hover:bg-gray-50'
          }`}
        >
          <div className="flex items-center">
            <span className="mr-3">{item.icon}</span>
            {/* Only show text if sidebar is open */}
            {sidebarOpen && <span>{item.id}</span>}
          </div>
          {/* Show chevron only if sidebar is open and item has children */}
          {sidebarOpen && hasChildren && (
            <span className="text-gray-400">
              {/* Dynamically render the correct icon based on isExpanded state */}
              {isExpanded ? <ChevronDown /> : <ChevronRight />}
            </span>
          )}
        </button>
        {/* Render children if sidebar is open, item has children, and is expanded */}
        {sidebarOpen && hasChildren && isExpanded && (
          <div className="pl-4"> {/* Indentation for nested items */}
            {item.children.map(child => renderSidebarItem(child, level + 1))}
          </div>
        )}
      </React.Fragment>
    );
  };

  // console.log("Rendering ChatbotUI component"); // Can be noisy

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
            ☰ {/* Placeholder for Menu icon */}
          </button>
        </div>

        <div className="flex-1 overflow-y-auto">
          <nav className="p-2">
            {sidebarSections.map(section => renderSidebarItem(section))}
          </nav>
        </div>

        <div className="p-4 border-t border-gray-200">
          <button className="flex items-center text-gray-600 hover:text-gray-900 w-full px-3 py-2 rounded-md text-sm" onClick={() => console.log("Settings button clicked")}>
            ⚙️ {/* Placeholder for Settings icon */}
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
                onFocus={() => console.log("Search input focused")}
                onChange={(e) => console.log("Search input changed:", e.target.value)}
              />
              <span className="absolute left-3 top-2.5 text-gray-400">🔍</span> {/* Placeholder for Search icon */}
            </div>
          </div>

          <button className="ml-4 bg-blue-600 text-white px-4 py-2 rounded-md flex items-center hover:bg-blue-700" onClick={() => console.log("New Chat button clicked")}>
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
                <span className="mr-2 animate-spin">⏳</span> {/* Placeholder for loading spinner */}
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
                onChange={(e) => {
                  console.log("Textarea value changed:", e.target.value);
                  setInputValue(e.target.value);
                }}
                onKeyDown={handleKeyDown}
                placeholder="Type your message..."
                className="w-full pl-4 pr-12 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 resize-none"
                rows={3}
                onFocus={() => console.log("Textarea focused")}
              />
              <button
                onClick={handleSend}
                className="absolute right-3 bottom-3 p-2 rounded-full bg-blue-600 text-white hover:bg-blue-700 disabled:bg-blue-300"
                disabled={inputValue.trim() === '' || isLoading}
              >
                ➤ {/* Placeholder for Send icon */}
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
