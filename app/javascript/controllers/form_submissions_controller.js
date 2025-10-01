import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["fieldSelect", "table"]

  connect() {
    console.log("FormSubmissions connected")
  }

  async filter() {
    const selectedOption = this.fieldSelectTarget.selectedOptions[0]
    const fieldId = this.fieldSelectTarget.value
    const position = selectedOption.dataset.position
    const formId = this.data.get("formId")

    if (!fieldId) return

    const response = await fetch(`/forms/${formId}/submissions/query?field_id=${fieldId}&position=${position}`)
    const data = await response.json()

    this.renderTable(data.values)
  }

  renderTable(values) {
    const tbody = this.tableTarget.querySelector("tbody")
    tbody.innerHTML = ""

    values.forEach(value => {
      const tr = document.createElement("tr")
      tr.innerHTML = `<td>${value}</td>`
      tbody.appendChild(tr)
    })
  }
}
