# FormPress

FormPress is a minimal Rails application for building forms, adding fields, and collecting submissions with support for field value analytics.

---

## 📌 Purpose

- Create forms with arbitrary fields (text, number, date).  
- Each form can be filled multiple times — submissions are stored.  
- Track all values of a specific field across submissions for analysis.

---

## 🏗️ Project Structure

- `Form` — represents a form with a title and a set of fields.  
- `Field` — represents a field, reusable across multiple forms.  
- `FormComponent` — specific field instance in a form with a position and custom name.  
- `Submission` — represents a form submission.  
- `Entry` — stores the value of a specific field in a submission.  

---

## ⚡ Features

- **Form Builder**: dynamically add fields to a form using Turbo + Stimulus.  
- **Form Submission**: fill out forms and save field values.  
- **Querying**: retrieve all values of a specific field using `SubmissionsQuery`.  
- **Filters**: filter submissions by field and component position.  

---

## 🛠️ Installation

```bash
git clone <repository_url>
cd form_press
bundle install
rails db:setup
rails db:migrate
rails db:seed
rails server
