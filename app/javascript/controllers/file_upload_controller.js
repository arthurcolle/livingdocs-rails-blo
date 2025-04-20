import { Controller } from "@hotwired/stimulus"

/**
 * File Upload Controller
 * 
 * Handles file upload UI interactions
 */
export default class extends Controller {
  static targets = ["dropzone", "fileList", "fileInput", "uploadCount", "uploadQueue"]
  
  connect() {
    this.setupDragAndDrop()
    this.fileCount = 0
  }
  
  setupDragAndDrop() {
    if (!this.hasDropzoneTarget) return
    
    // Prevent default drag behaviors
    ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
      this.dropzoneTarget.addEventListener(eventName, this.preventDefaults, false)
    })
    
    // Highlight drop area when item is dragged over it
    ['dragenter', 'dragover'].forEach(eventName => {
      this.dropzoneTarget.addEventListener(eventName, this.highlight.bind(this), false)
    })
    
    // Unhighlight drop area when item is dragged out of it
    ['dragleave', 'drop'].forEach(eventName => {
      this.dropzoneTarget.addEventListener(eventName, this.unhighlight.bind(this), false)
    })
    
    // Handle dropped files
    this.dropzoneTarget.addEventListener('drop', this.handleDrop.bind(this), false)
  }
  
  preventDefaults(e) {
    e.preventDefault()
    e.stopPropagation()
  }
  
  highlight() {
    this.dropzoneTarget.classList.add('bg-indigo-50', 'border-indigo-300')
  }
  
  unhighlight() {
    this.dropzoneTarget.classList.remove('bg-indigo-50', 'border-indigo-300')
  }
  
  handleDrop(e) {
    const dt = e.dataTransfer
    const files = dt.files
    
    this.handleFiles(files)
  }
  
  handleFileInputChange(event) {
    event.preventDefault()
    this.handleFiles(event.target.files)
  }
  
  handleFiles(files) {
    if (!files || files.length === 0) return
    
    Array.from(files).forEach(file => {
      this.addFileToList(file)
    })
    
    this.updateFileCount()
    this.showUploadQueue()
  }
  
  addFileToList(file) {
    if (!this.hasFileListTarget) return
    
    const fileItem = document.createElement('div')
    fileItem.className = 'flex items-center justify-between p-2 border border-gray-200 rounded mb-2'
    
    const fileInfo = document.createElement('div')
    fileInfo.className = 'flex items-center'
    
    const fileIcon = document.createElement('div')
    fileIcon.className = 'text-indigo-500 mr-2'
    fileIcon.innerHTML = this.getFileTypeIcon(file.name)
    
    const fileName = document.createElement('div')
    fileName.className = 'flex flex-col'
    fileName.innerHTML = `
      <span class="text-sm font-medium text-gray-700">${file.name}</span>
      <span class="text-xs text-gray-500">${this.formatFileSize(file.size)}</span>
    `
    
    fileInfo.appendChild(fileIcon)
    fileInfo.appendChild(fileName)
    
    const removeButton = document.createElement('button')
    removeButton.type = 'button'
    removeButton.className = 'text-red-500 hover:text-red-700'
    removeButton.innerHTML = `
      <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg">
        <path fill-rule="evenodd" d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z" clip-rule="evenodd"></path>
      </svg>
    `
    removeButton.addEventListener('click', () => {
      fileItem.remove()
      this.fileCount--
      this.updateFileCount()
    })
    
    fileItem.appendChild(fileInfo)
    fileItem.appendChild(removeButton)
    this.fileListTarget.appendChild(fileItem)
    
    this.fileCount++
  }
  
  updateFileCount() {
    if (!this.hasUploadCountTarget) return
    
    this.uploadCountTarget.textContent = `${this.fileCount} ${this.fileCount === 1 ? 'file' : 'files'} selected`
    
    // Enable or disable upload button based on file count
    const uploadButton = this.element.querySelector('#process-upload')
    if (uploadButton) {
      uploadButton.disabled = this.fileCount === 0
    }
  }
  
  showUploadQueue() {
    if (!this.hasUploadQueueTarget) return
    
    this.uploadQueueTarget.classList.remove('hidden')
  }
  
  hideUploadQueue() {
    if (!this.hasUploadQueueTarget) return
    
    this.uploadQueueTarget.classList.add('hidden')
  }
  
  cancelUpload() {
    if (!this.hasFileListTarget || !this.hasFileInputTarget) return
    
    this.fileListTarget.innerHTML = ''
    this.fileInputTarget.value = ''
    this.fileCount = 0
    this.updateFileCount()
    this.hideUploadQueue()
  }
  
  processUpload(event) {
    event.preventDefault()
    const button = event.currentTarget
    
    // Check if there are files to upload
    if (this.fileCount === 0) {
      return
    }
    
    // Show loading state
    button.innerHTML = `
      <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
      </svg>
      Uploading...
    `
    button.disabled = true
    
    // Get all files from the list
    const fileItems = this.fileListTarget.querySelectorAll('.file-item')
    const formData = new FormData()
    
    // In a real app, you would add files to FormData and submit to server
    // For demo purposes, we'll just simulate a successful upload
    setTimeout(() => {
      if (this.hasUploadQueueTarget) {
        this.uploadQueueTarget.innerHTML = `
          <div class="text-center py-4">
            <svg class="mx-auto h-12 w-12 text-green-500" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <h3 class="mt-2 text-lg font-medium text-gray-900">Files uploaded successfully!</h3>
            <p class="mt-1 text-sm text-gray-500">Your files have been added to the knowledge base and are being processed.</p>
            <button type="button" class="mt-4 px-4 py-2 bg-indigo-600 text-white rounded-md hover:bg-indigo-700" data-action="file-upload#closeSuccessMessage">
              Got it
            </button>
          </div>
        `
      }
    }, 1500)
  }
  
  closeSuccessMessage() {
    this.hideUploadQueue()
    
    if (this.hasFileListTarget && this.hasFileInputTarget) {
      this.fileListTarget.innerHTML = ''
      this.fileInputTarget.value = ''
      this.fileCount = 0
    }
  }
  
  formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes'
    
    const k = 1024
    const sizes = ['Bytes', 'KB', 'MB', 'GB']
    const i = Math.floor(Math.log(bytes) / Math.log(k))
    
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
  }
  
  getFileTypeIcon(filename) {
    const extension = filename.split('.').pop().toLowerCase()
    
    const iconMap = {
      pdf: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M12.819 14.427c.064.267.077.679-.021.948-.128.351-.381.528-.754.528h-.637v-2.12h.496c.474 0 .803.173.916.644zm3.091-8.65c2.047.479 4.805.281 6.09-1.179-1.494 1.998-5.23 5.708-7.432 7.909 1.594 1.406 2.219 3.48 2.919 5.224-1.251-.114-2.244-.902-3.322-1.871-.95.501-1.667 1.472-2.388 2.07.21-1.953-.557-3.99-1.531-5.599-.52.832-1.029 1.676-1.252 2.562-.545-1.444-.403-3.095-.404-4.716-.618.701-1.019 1.609-1.092 2.596-.799-2.113.241-4.84 2.263-6.245-1.522-1.093-4.229-2.317-5.424-3.262 1.131 0 2.262-.08 3.38-.222 1.218-.154 2.148-.601 2.635-1.624.498.3 1.008.573 1.54.8 1.01.43 2.02.771 3.027.771.377 0 .751-.052 1.125-.156-.196.845-.713 1.525-1.534 1.943z"/></svg>',
      doc: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M12.186 14.552c-.617 0-.977.587-.977 1.373 0 .791.371 1.35.983 1.35.617 0 .971-.588.971-1.374 0-.726-.348-1.349-.977-1.349z"/><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm.5 17h-7a.5.5 0 0 1 0-1h7a.5.5 0 0 1 0 1zm0-2h-7a.5.5 0 0 1 0-1h7a.5.5 0 0 1 0 1zm-3.771-5.366c0 1.043-.679 1.516-1.369 1.516-.259 0-.492-.057-.708-.158l.965-3.083c.204.012.399.08.399.08.532.074.713-.072.713-.072v-.563c0-.252-.161-.485-.485-.485-.161 0-.323.033-.484.066-.162.033-.323.068-.485.068-.162 0-.323-.035-.485-.068-.161-.033-.323-.066-.484-.066-.324 0-.485.233-.485.485v.563s.181.146.713.072c0 0 .171-.068.399-.08l-.965 3.083c-.216.101-.449.158-.708.158-.69 0-1.369-.473-1.369-1.516 0-1.357 1.122-2.408 2.518-2.408 1.394 0 2.518 1.051 2.518 2.408zm2.188-.536c0-.893-.641-1.553-1.496-1.553-.849 0-1.496.66-1.496 1.553 0 .893.647 1.553 1.496 1.553.849 0 1.496-.66 1.496-1.553z"/></svg>',
      xls: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zM9.293 13.707l2.293 2.293-2.293 2.293a.999.999 0 1 0 1.414 1.414L13 17.414l2.293 2.293a.999.999 0 1 0 1.414-1.414L14.414 16l2.293-2.293a.999.999 0 1 0-1.414-1.414L13 14.586l-2.293-2.293a.999.999 0 1 0-1.414 1.414zM14 9h-1V4l5 5h-4z"/></svg>',
      jpg: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm-2 8c1.103 0 2 .897 2 2s-.897 2-2 2-2-.897-2-2 .897-2 2-2zm6 8H6v-1.001c0-2.757 2.243-5 5-5h2c2.757 0 5 2.243 5 5V18z"/></svg>',
      png: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm-2 8c1.103 0 2 .897 2 2s-.897 2-2 2-2-.897-2-2 .897-2 2-2zm6 8H6v-1.001c0-2.757 2.243-5 5-5h2c2.757 0 5 2.243 5 5V18z"/></svg>',
      txt: '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zM9 18H7v-2h2v2zm0-4H7v-2h2v2zm0-4H7V8h2v2zm6 8h-4v-2h4v2zm0-4h-4v-2h4v2zm0-4h-4V8h4v2zm-1-3V3l5 5h-5z"/></svg>'
    }
    
    return iconMap[extension] || '<svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm4 18H6V4h7v5h5v11z"/></svg>'
  }
}
