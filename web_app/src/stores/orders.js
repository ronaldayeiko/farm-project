import { defineStore } from 'pinia'
import api from '@/services/api'        

export const useOrdersStore = defineStore('orders', {
  
  state: () => ({
    orders: {}
  }),

  actions: {
    
    async fetchAllOrders(token) {
      const response = await api.get('fetchAllOrders', {
        
        headers: {
          
          Authorization: `Bearer ${token}`
        }
      })
      this.orders = response.data
    },

    checkout(payload) {
      const existingKeys = Object.keys(this.orders).map(Number)
    
      let nextKey = (existingKeys.length > 0 ? Math.max(...existingKeys) : 0) + 1

      Object.values(payload).forEach((cartItem) => {
        const calculatedTotalPaid = Number(cartItem.price) * Number(cartItem.quantity)

        this.orders[nextKey] = {
          id: nextKey,
          customer_id: 4,           // TODO: get id from user data
          product_id: cartItem.id,
          quantity: cartItem.quantity,
          total_paid: calculatedTotalPaid,
          status: 'processing'
        }

        nextKey++   
      })
    }
  }
})