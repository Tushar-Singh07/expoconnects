# ExpoConnect: Business Expo Management & Lead Tracking Platform

> A secure, role-based, cloud-connected mobile platform for managing business expos, trade fairs, exhibitors, visitors, staff, QR-based entry verification, and business lead tracking.

## 📌 Project Overview

ExpoConnect is a mobile-first exhibition and event management platform designed to replace manual registration, paper-based entry passes, disconnected coordination, and unstructured lead collection with a centralized digital workflow.

The platform supports four user roles:

- **Administrator** – manages events, exhibitors, staff, registrations, analytics, and reports.
- **Exhibitor** – manages company profiles, stalls, products/services, inquiries, and business leads.
- **Staff** – scans visitor QR codes and verifies event entry/check-in.
- **Visitor** – discovers events, registers online, receives a digital QR pass, explores exhibitors, and submits inquiries.

The project is developed as **Major Project-I (01CE0609)** for the Bachelor of Technology in Computer Engineering at **Marwadi University, Rajkot**.

---

## 🎯 Objectives

- Digitize business expo and event management.
- Replace paper-based registration and entry passes with digital workflows.
- Provide secure role-based access for Admin, Exhibitor, Staff, and Visitor.
- Generate unique QR-based visitor entry passes.
- Enable fast QR scanning and real-time check-in verification.
- Allow exhibitors to manage stalls, products/services, inquiries, and leads.
- Provide centralized event administration and analytics.
- Reduce paperwork, waiting time, duplicate entries, and manual effort.
- Provide a scalable foundation for future payments, notifications, AI recommendations, and advanced analytics.

---

## ✨ Key Features

### 🔐 Authentication & Authorization
- User registration and login
- JWT-based authentication
- Role-based access control
- Dedicated dashboard for each user role
- Protected REST API routes

### 👤 Visitor Management
- Browse upcoming exhibitions
- View event and exhibitor information
- Register for events
- Generate a unique digital QR entry pass
- Explore exhibitor stalls
- Submit inquiries to exhibitors
- Track event/trade history

### 🏢 Exhibitor Management
- Manage company profile
- Create and manage stalls
- Add products and services
- View visitor interactions
- Receive and respond to inquiries
- Convert inquiries into business leads
- Track lead status and lead score

### 📱 Staff & QR Verification
- Scan visitor QR codes using the mobile application
- Verify registration and ticket validity
- Detect invalid or already-used QR passes
- Record real-time check-ins
- View check-in history

### 🛠️ Admin Management
- Create and manage events
- Manage exhibitors and stalls
- Assign staff to events
- Monitor visitor registrations
- Monitor QR check-ins
- View analytics and reports

### 📊 Analytics & Reporting
- Registration insights
- Attendance/check-in information
- Visitor engagement
- Lead-generation information
- Event performance reporting

### ☁️ Cloud & Media
- MongoDB for application data
- Cloudinary for event and stall images
- Render for backend hosting
- REST API communication between mobile frontend and backend

---

## 🏗️ System Architecture

ExpoConnect follows a three-tier, modular architecture:

```text
┌──────────────────────────────────────────────┐
│              Flutter Mobile App              │
│                                              │
│ Visitor │ Exhibitor │ Staff │ Administrator  │
│                                              │
│ Riverpod │ Dio │ QR UI │ QR Scanner          │
└──────────────────────┬───────────────────────┘
                       │
                       │ REST API / JSON
                       ▼
┌──────────────────────────────────────────────┐
│             Node.js + Express.js             │
│                                              │
│ Authentication │ Events │ Stalls             │
│ Registrations │ QR Verification              │
│ Inquiries │ Leads │ Analytics                │
│ JWT Authorization                             │
└──────────────────────┬───────────────────────┘
                       │
          ┌────────────┼─────────────┐
          ▼            ▼             ▼
     ┌─────────┐  ┌───────────┐  ┌──────────┐
     │ MongoDB │  │ Cloudinary│  │  Render  │
     │ Database│  │   Media   │  │ Hosting  │
     └─────────┘  └───────────┘  └──────────┘
```

QR generation is handled in the Flutter application, while QR scanning uses `mobile_scanner` with Google ML Kit for on-device verification.

---

## 🧰 Technology Stack

### Frontend
| Technology | Purpose |
|---|---|
| Flutter | Cross-platform mobile application |
| Dart | Application programming language |
| Riverpod | State management |
| Dio | HTTP/API communication |
| qr_flutter | QR entry-pass generation |
| mobile_scanner | QR code scanning |
| Google ML Kit | On-device QR scanning |

### Backend
| Technology | Purpose |
|---|---|
| Node.js | Backend runtime |
| Express.js | REST API framework |
| JWT | Authentication and authorization |
| Mongoose | MongoDB ODM |
| MongoDB | Database |
| Cloudinary | Cloud image/media storage |
| Render | Backend hosting |

### Development Tools
- Visual Studio Code
- Android Studio
- Git
- GitHub
- Postman or equivalent API testing tool

---

## 📂 Project Structure

A recommended repository organization is:

```text
ExpoConnect/
│
├── frontend/
│   ├── lib/
│   │   ├── core/
│   │   ├── models/
│   │   ├── providers/
│   │   ├── repositories/
│   │   ├── services/
│   │   ├── routing/
│   │   ├── screens/
│   │   │   ├── auth/
│   │   │   ├── visitor/
│   │   │   ├── exhibitor/
│   │   │   ├── staff/
│   │   │   └── admin/
│   │   ├── widgets/
│   │   └── main.dart
│   ├── assets/
│   ├── test/
│   └── pubspec.yaml
│
├── backend/
│   ├── src/
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── middleware/
│   │   ├── models/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── validators/
│   │   └── sockets/
│   ├── server.js
│   ├── package.json
│   └── .env.example
│
├── docs/
│   ├── diagrams/
│   ├── screenshots/
│   └── project-report/
│
└── README.md
```

> Adjust the folder names above to match the final repository structure if the implementation differs.

---

## 🚀 Getting Started

### Prerequisites

Install the following before running the project:

- Flutter SDK
- Dart SDK
- Android Studio / Android SDK
- Node.js LTS
- npm
- MongoDB or MongoDB Atlas
- Git
- Cloudinary account for image storage

A smartphone/emulator with camera access is recommended for QR scanning.

### 1. Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd ExpoConnect
```

### 2. Setup Backend

```bash
cd backend
npm install
```

Create a `.env` file:

```env
PORT=5000
MONGODB_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret

CLOUDINARY_CLOUD_NAME=your_cloudinary_cloud_name
CLOUDINARY_API_KEY=your_cloudinary_api_key
CLOUDINARY_API_SECRET=your_cloudinary_api_secret

CLIENT_URL=your_frontend_origin
```

Start the backend:

```bash
npm run dev
```

Or, if the project does not define a development script:

```bash
node server.js
```

### 3. Setup Flutter Frontend

Open a new terminal:

```bash
cd frontend
flutter pub get
```

Run the application:

```bash
flutter run
```

For a connected Android device:

```bash
flutter devices
flutter run
```

> Update the API base URL in the Flutter configuration so that the mobile application points to your local or deployed backend.

---

## 🔑 Environment Variables

Never commit real credentials to GitHub.

Use a `.env` file locally and provide an `.env.example` file containing only placeholders.

Example:

```env
MONGODB_URI=
JWT_SECRET=
CLOUDINARY_CLOUD_NAME=
CLOUDINARY_API_KEY=
CLOUDINARY_API_SECRET=
PORT=5000
```

Add sensitive files to `.gitignore`:

```gitignore
.env
.env.*
!.env.example
node_modules/
build/
.dart_tool/
.idea/
.vscode/
```

---

## 🔌 REST API Overview

The backend exposes REST APIs consumed by the Flutter application.

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/auth/register` | Register a new user |
| POST | `/api/auth/login` | Authenticate user and issue JWT |
| GET | `/api/events` | Browse available events |
| POST | `/api/events` | Create an event |
| POST | `/api/stalls` | Create/update an exhibitor stall |
| POST | `/api/registrations` | Register visitor and generate QR pass |
| POST | `/api/registrations/verify` | Verify QR and record check-in |
| POST | `/api/inquiries` | Submit visitor inquiry |
| PATCH | `/api/inquiries/:id/lead` | Convert inquiry into a lead |
| GET | `/api/reports/analytics` | Fetch event analytics |

---

## 🔄 Main Application Workflow

```text
User Registration / Login
          │
          ▼
   Role Identification
          │
   ┌──────┼────────┬─────────┐
   ▼      ▼        ▼         ▼
Visitor Exhibitor Staff     Admin
   │      │        │         │
   │      │        │         ├── Manage Events
   │      │        │         ├── Manage Exhibitors
   │      │        │         ├── Manage Staff
   │      │        │         └── View Analytics
   │      │        │
   │      │        └── Scan Visitor QR
   │      │              │
   │      │              ▼
   │      │        Verify Registration
   │      │
   │      ├── Manage Stall
   │      ├── Products/Services
   │      └── Manage Leads
   │
   ├── Browse Events
   ├── Register
   ├── Receive QR Pass
   ├── Explore Exhibitors
   └── Submit Inquiry
                │
                ▼
          Exhibitor Inquiry
                │
                ▼
         Lead Conversion
```

---

## 🔐 Security

ExpoConnect uses:

- JWT-based authentication
- Role-based authorization
- Protected backend routes
- Centralized user and role management
- Secure cloud database access
- Cloudinary-based media storage
- Environment variables for sensitive configuration
- QR verification to reduce duplicate/invalid entry

---

## 🧪 Testing

The project uses multiple testing approaches:

- Unit Testing
- Integration Testing
- Functional Testing
- System Testing
- Security Testing
- Performance Testing
- Compatibility Testing
- User Acceptance Testing (UAT)

### Sample Test Coverage

| Test Case | Scenario | Result |
|---|---|---|
| TC-01 | Visitor registration | Pass |
| TC-02 | Role-based login | Pass |
| TC-03 | Admin creates event | Pass |
| TC-04 | Visitor browses events | Pass |
| TC-05 | Event registration and QR generation | Pass |
| TC-06 | Staff QR scanning | Pass |
| TC-07 | Invalid/duplicate QR scan | Pass |
| TC-08 | Visitor submits inquiry | Pass |
| TC-09 | Inquiry converted to lead | Pass |
| TC-10 | Admin analytics dashboard | Pass |

---

## ☁️ Deployment

The backend is designed for cloud deployment and the project report documents deployment on **Render**.

Typical deployment flow:

```text
GitHub Repository
       │
       ▼
 Backend Build / Deploy
       │
       ▼
     Render
       │
       ├──────────────► MongoDB Atlas
       │
       └──────────────► Cloudinary
```

The mobile application can be run and tested locally on Android/iOS devices or emulators. App-store publication is not required for the academic project unless separately planned.

---

## 📱 Application Modules

### Visitor
- Registration/Login
- Event discovery
- Event details
- Event registration
- QR entry pass
- Exhibitor/stall discovery
- Inquiry submission
- Event history

### Exhibitor
- Company profile
- Stall management
- Product/service listing
- Visitor interaction
- Inquiry management
- Lead tracking

### Staff
- Event assignment
- QR scanner
- Registration verification
- Check-in management
- Check-in history

### Administrator
- Event management
- Exhibitor management
- Staff assignment
- Visitor/registration monitoring
- QR check-in monitoring
- Analytics and reports

---

## 🗄️ Core Data Entities

The platform manages data related to:

- Users
- Events
- Stalls
- Registrations
- Inquiries
- Leads
- Analytics Reports

The database layer uses MongoDB with Mongoose schemas and referenced relationships.

---

## 📈 Benefits

- Paperless event registration
- Faster venue entry
- Reduced duplicate/invalid entries
- Centralized event management
- Better exhibitor lead tracking
- Real-time check-in information
- Role-specific user experience
- Cloud-based data and media management
- Scalable architecture for future enhancements

---

## ⚠️ Current Limitations

The current project version does not include:

- Integrated online payment gateway
- Push notifications
- AI-based event/exhibitor recommendations
- Indoor venue navigation
- Large-scale multi-gate load-balanced QR verification
- Full large-scale production optimization for thousands of concurrent visitors

The platform also depends on internet connectivity for backend and cloud-service communication.

---

## 🔮 Future Enhancements

Planned or possible future improvements include:

1. **Online Ticket Payments**
   - Secure payment gateway integration
   - Paid event registration and ticket booking

2. **Push Notifications**
   - Event reminders
   - Announcements
   - Registration updates

3. **AI-Based Recommendations**
   - Personalized event recommendations
   - Exhibitor recommendations based on visitor interests

4. **Advanced Attendance Analytics**
   - Check-in trends
   - Visitor behavior
   - Event performance analysis

5. **Networking & Meeting Management**
   - Visitor-exhibitor networking
   - Contact exchange
   - Meeting scheduling

6. **Multi-Language Support**
   - Improved accessibility for diverse users

7. **Multiple Entry Gates**
   - Parallel QR verification
   - Load-balanced check-in infrastructure

8. **Indoor Navigation**
   - Stall location assistance
   - Venue navigation

9. **Advanced Organizer Analytics**
   - Detailed dashboards
   - Business intelligence reports

---

## 🌱 Sustainable Development Goals

ExpoConnect supports the following SDG areas:

| SDG | Contribution |
|---|---|
| **SDG 8 – Decent Work and Economic Growth** | Helps exhibitors manage qualified business leads and supports business growth through better expo participation. |
| **SDG 9 – Industry, Innovation and Infrastructure** | Provides a modern cloud-based digital infrastructure for exhibition management. |
| **SDG 12 – Responsible Consumption and Production** | Reduces paper usage by digitizing registration, tickets, and entry verification. |

---

## 📚 Project Documentation

The project report contains:

- Introduction and problem analysis
- Literature review
- Requirements and feasibility study
- Proposed system
- Class diagram
- Use case diagram
- ER/database design
- Data flow diagrams
- System architecture
- REST API overview
- Module specifications
- Testing strategy and test cases
- Application screenshots
- Conclusion and future enhancements
- SDG mapping

---

## 👥 Project Team

**ExpoConnect: Business Expo Management & Lead Tracking Platform**

### Team Members

- **Tushar Kumar Singh**
- **Manish Kumar**
- **Tunna Ahmad**

### Academic Details

- **Degree:** Bachelor of Technology in Computer Engineering
- **Project:** Major Project-I (01CE0609)
- **University:** Marwadi University, Rajkot
- **Academic Year:** 2026–27
- **Project Guide:** Prof. Jaydeep Ratanpara

---

## 🤝 Contribution

This is an academic project developed collaboratively by the project team.

For future development:

1. Fork the repository.
2. Create a feature branch.

```bash
git checkout -b feature/your-feature
```

3. Make your changes.
4. Test the changes.
5. Commit the changes.

```bash
git add .
git commit -m "Add: your feature"
```

6. Push the branch.

```bash
git push origin feature/your-feature
```

7. Open a Pull Request.

---

## 📝 Git Workflow

Recommended commit format:

```text
feat: add visitor registration
feat: add QR verification
fix: resolve authentication issue
fix: correct lead conversion workflow
refactor: improve event service
docs: update README
test: add registration test cases
```

---

## 📄 License

This project was developed for academic and educational purposes as part of Major Project-I at Marwadi University.

If this repository is later released as an open-source project, add an appropriate license such as MIT after confirming the intended usage and ownership requirements.

---

## ⭐ Acknowledgement

We would like to thank our project guide, department, faculty members, teammates, family, and friends for their guidance, support, and encouragement throughout the development of ExpoConnect.

---

## 📌 Project Status

**Status:** Academic Major Project – I  
**Platform:** Cross-platform Mobile Application  
**Frontend:** Flutter + Dart  
**Backend:** Node.js + Express.js  
**Database:** MongoDB  
**Authentication:** JWT  
**QR:** qr_flutter + mobile_scanner / Google ML Kit  
**Media Storage:** Cloudinary  
**Backend Hosting:** Render  
**Version Control:** Git + GitHub
