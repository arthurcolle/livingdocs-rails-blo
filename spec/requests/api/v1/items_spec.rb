require 'swagger_helper'

RSpec.describe 'Items API', type: :request do
  path '/api/v1/items' do
    get 'Retrieves all items' do
      tags 'Items'
      produces 'application/json'
      
      response '200', 'items found' do
        schema type: :object,
          properties: {
            items: {
              type: :array,
              items: {
                type: :object,
                properties: {
                  id: { type: :integer },
                  name: { type: :string }
                },
                required: ['id', 'name']
              }
            }
          }
          
        run_test!
      end
    end
    
    post 'Creates an item' do
      tags 'Items'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string }
        },
        required: ['name']
      }
      
      response '201', 'item created' do
        let(:item) { { name: 'New Item' } }
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string }
          },
          required: ['id', 'name']
          
        run_test!
      end
    end
  end
  
  path '/api/v1/items/{id}' do
    get 'Retrieves an item' do
      tags 'Items'
      produces 'application/json'
      parameter name: :id, in: :path, type: :integer
      
      response '200', 'item found' do
        let(:id) { 1 }
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string }
          },
          required: ['id', 'name']
          
        run_test!
      end
    end
  end
end