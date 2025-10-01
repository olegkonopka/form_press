import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["fieldsContainer", "availableField", "componentName"]

  connect() {
    console.log("FormBuilder connected")
  }

  addField(event) {
    event.preventDefault()
    
    const selectedOption = this.availableFieldTarget.value
    if (!selectedOption) return
  
    const fieldType = this.availableFieldTarget.selectedOptions[0].text
    const fieldId = selectedOption
    const componentName = this.componentNameTarget.value.trim()
    if (!componentName) {
      alert("Please enter a component name")
      return
    }
    
    const template = document.createElement("div")
    template.classList.add("field-item")
    template.dataset.fieldId = fieldId
    template.dataset.componentName = componentName
    template.innerHTML = `
      <input type="hidden" name="form[fields][][name]" value="${componentName}" />
      <input type="hidden" name="form[fields][][field_id]" value="${fieldId}" />
      <span>${fieldType} - ${componentName}</span>
      <button data-action="click->form-builder#removeField">Remove</button>
    `
    this.fieldsContainerTarget.appendChild(template)
    this.componentNameTarget.value = ""
  }
  

  removeField(event) {
    event.preventDefault()
    event.currentTarget.closest(".field-item").remove()
  }
}
