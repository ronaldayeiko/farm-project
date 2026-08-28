import { ref } from 'vue'
import { defineStore } from 'pinia'
import api from '../services/api'

export const useProductsStore = defineStore('products', {
  state: () => {
    const products = ref([])
    const categories = ref([])
    const error = ref('')
    const loading = ref(false)
    const selectedProduct = ref(null)

    async function fetchProducts() {
      const response = await api.get('fetchAllProducts')
      products.value = response.data
    }

    async function fetchCategories() {
      const response = await api.get('fetchAllCategories')
      categories.value = response.data
    }

    return {
      products,
      categories,
      error,
      loading,
      selectedProduct,
      fetchProducts,
      fetchCategories
    }
  },

  actions: {
    updateSelectedProduct(payload) {
      this.selectedProduct = payload
    },

    async addProduct(data, token) {
      try {
        this.loading = true

        await api.post('addProduct', data, {
          headers: {
            Authorization: `Bearer ${token}`,
            'Content-Type': 'multipart/form-data'
          }
        })

        this.error = ''
        await this.fetchProducts()

      } catch (err) {
        this.error =
          err.response?.data?.message || 'Creating product failed'

        throw err

      } finally {
        this.loading = false
      }
    },

    async deleteProduct(id, token) {
      try {
        this.loading = true

        await api.delete(`deleteProduct/${id}`, {
          headers: {
            Authorization: `Bearer ${token}`
          }
        })

        this.error = ''
        await this.fetchProducts()

      } catch (err) {
        this.error =
          err.response?.data?.message || 'Deleting product failed'

        throw err

      } finally {
        this.loading = false
      }
    },

    updateProduct(id, payload) {
      const product = Object.entries(this.products).find(
        ([key, item]) => item.id === id
      )

      if (!product) {
        console.error(`No product found with id: ${id}`)
        return
      }

      const [objectKey] = product

      this.products[objectKey] = {
        ...this.products[objectKey],
        ...payload
      }
    }
  },

  persist: true
})