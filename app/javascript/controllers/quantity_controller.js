import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="quantity"
export default class extends Controller {
  static targets = ["quantity", "amount", "submit"]
  static values = { lotPrice: Number }

  connect() {
    this.updateAmount()
  }

  updateAmount() {
    const quantity = parseInt(this.quantityTarget.value) || 0
    const amount = this.lotPriceValue * quantity
    this.amountTarget.textContent = amount.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })

    const amountContainer = document.querySelector('.amount-container')

    if (quantity > 0) {
      amountContainer.style.display = 'flex'
      this.submitTarget.disabled = false
    } else {
      amountContainer.style.display = 'none'
      this.submitTarget.disabled = true
    }
  }
  
  increment() {
    let value = parseInt(this.quantityTarget.value) || 0
    this.quantityTarget.value = value + 1
    this.updateAmount()
  }

  decrement() {
    let value = parseInt(this.quantityTarget.value) || 0
    if (value >= 1) {
      this.quantityTarget.value = value - 1
      this.updateAmount()
    }
  }
}
