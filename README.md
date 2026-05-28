# Clinic Management System (Ruby on Rails 8)

A production-ready clinic management application featuring a dynamic scheduling system and multi-role access control. This project demonstrates advanced Rails patterns, including Service Objects, strict business-rule validations, and RESTful API integration.

## 🚀 Project Status

- **GitHub Repository:** [AndriiKharkhalis/clinic_management_rails](https://github.com/AndriiKharkhalis/clinic_management_rails)
- **Deployment:** In progress (coming soon)
- **Admin Access:** `admin@example.com` / `password`

## ✨ Key Features

### 👤 Patient (User)

- **Smart Booking:** Choose specific 30-minute time slots. The system automatically shifts or hides past slots and occupied times based on the application time zone (`Time.zone.now`).
- **Dashboard:** Track personal appointment history, view active/past visits, and read doctor recommendations in real-time.
- **Appointment Cancellation:** Patients can securely cancel upcoming appointments directly from their profile with full `data-turbo-confirm` verification.
- **Phone-based Auth:** Secure authentication using a unique phone number and password via Devise.

### 👨‍⚕️ Doctor

- **Appointment Management:** Real-time dashboard displaying scheduled patients with precise time slots, sorting active and cancelled entries.
- **Medical Workflow:** Submit recommendations that automatically transition appointments from `Open` to `Closed` status.
- **Capacity Control:** Built-in constraint preventing more than **10 active appointments** simultaneously per doctor to eliminate burnout.

### 🔑 Admin (ActiveAdmin)

- **Operational Control:** Full CRUD interface for managing Doctors, Patients, and Medical Categories.
- **Appointment Lifecycle:** Back-office capability to manually create and manage appointments using a custom Native HTML5 Datetime Picker with a 30-minute stepping block.
- **Analytics:** Access doctor real-time availability slots and overall workload status directly from the admin panel.

## 🏗 Advanced Architecture

- **Service Objects:** Core business logic is strictly decoupled from models and controllers. Handled via standalone classes under `app/services/`:
  - `Appointments::CreateService` — workflow for initial booking and capacity checking.
  - `Appointments::CompleteService` — handles medical advice insertion and closing the visit.
  - `Appointments::CancelService` — encapsulates multi-tier security and time validations before cancellation.
- **Dynamic Scheduling Engine:** Custom internal mechanism for generation of 30-minute chunks based on strict criteria (preventing past booking and slot overlapping).
- **API Layer:** RESTful JSON endpoints implemented under the `api/v1` namespace to prove backend scalability for decoupled frontends or mobile integrations.

## 🛠 Tech Stack

- **Backend:** Ruby on Rails 8, PostgreSQL.
- **Architecture:** Service Object Pattern, REST API (JSON).
- **Authentication:** Devise (Customized for Phone Number).
- **Admin UI:** ActiveAdmin.
- **Frontend:** Bootstrap 5 (Responsive Layout), Bootstrap Icons.
- **Testing:** RSpec, Capybara.

## 📡 API Endpoints

The system provides a clear contract for external consumers:

- `GET /api/v1/doctors` — Returns a JSON array of all doctors wrapped with their category details.
- `GET /api/v1/doctors/:id` — Returns structural details about a single specific medical specialist.

## 🧪 Testing

The codebase enforces stability by mixing **Integration (Feature)** tests and **Unit (Service)** specs. Every single execution layer includes frozen string literals optimization (`# frozen_string_literal: true`).

- **Model Specs:** Verification of strict Polish (`+48XXXXXXXXX`) / Ukrainian phone format rules.
- **Service Specs (Unit):** Isolate testing of business restrictions inside `CancelService` (ensuring users can't cancel past or unauthorized slots).
- **Request Specs:** Comprehensive routing and JSON payload integrity validations.
- **Feature Specs (E2E via Capybara):** Complete real-world browser simulation for:
  - Doctor login, workspace tracking, and successful recommendation submission.
  - Patient login, profile dashboard management, and live appointment cancellation.

To execute the test suite:

```bash
bundle exec rspec
```

## ⚙️ Installation & Setup

1. **Clone the repository:**

   ```bash
   git clone https://github.com
   cd clinic_management_rails
   ```

2. **Install dependencies:**

   ```bash
   bundle install
   ```

3. **Database setup:**

   ```bash
   bin/rails db:create
   bin/rails db:migrate
   bin/rails db:seed
   ```

4. **Run the local server:**
   ```bash
   bin/rails s
   ```
   The application will be instantly live and available at [http://localhost:3000](http://localhost:3000)
