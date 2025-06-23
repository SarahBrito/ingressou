import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="quantity"
export default class extends Controller {
  static targets = ["quantity", "amount", "submit", "increment"]
  static values = { 
    lotPrice: Number, 
    quantity: { type: Number, default: 1 },
    ticketsAvailable: { type: Number}
  }

  connect() {
    this.quantityTarget.value = this.quantityValue
    this.updateAmount()
  }

  updateAmount() {
    this.quantityTarget.value = this.quantityValue
    const amount = this.lotPriceValue * this.quantityValue
    this.amountTarget.textContent = amount.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })

    const amountTarget = document.querySelector('.amount-container')

    if (this.quantityValue > 0) {
      amountTarget.style.display = 'flex'
      this.submitTarget.disabled = false
    } else {
      amountTarget.style.display = 'none'
      this.submitTarget.disabled = true
    }

    if (this.incrementTarget) {
      this.incrementTarget.disabled = this.quantityValue >= this.ticketsAvailableValue
    }
  }
  
  increment() {
    this.quantityValue = this.quantityValue + 1
    this.quantityTarget.value = this.quantityValue
    this.updateAmount()
  }

  decrement() {
    if (this.quantityValue > 1) {
      this.quantityValue = this.quantityValue - 1
      this.quantityTarget.value = this.quantityValue
      this.updateAmount()
    }
  }
}
