// Utility for managing class names with Tailwind CSS
import { clsx } from 'clsx'
import { twMerge } from 'tailwind-merge'

// Utility function to merge class names with Tailwind
// Prevents class conflicts by merging duplicate classes
export function cn(...inputs) {
  return twMerge(clsx(inputs))
}