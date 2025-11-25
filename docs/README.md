# WorkAbroadly Documentation

Welcome to the comprehensive documentation for the WorkAbroadly platform!

## 📚 Available Documentation

### 1. **Architecture Overview** (`architecture-overview.html`)
**Best for:** Understanding the big picture, system design, and technology choices

**What's inside:**
- 🏗️ Complete system architecture diagram
- 🛠️ Technology stack breakdown with versions
- 🔄 Data flow visualization (request-response cycle)
- 🔐 Authentication flow (Google OAuth + JWT)
- 📡 API endpoints reference
- 🗃️ Database schema overview
- ⚙️ Environment configuration guide
- 🚀 Deployment architecture

**Open in browser:** Simply double-click the file or open with any web browser.

---

### 2. **Step-by-Step Build Guide** (`build-guide.html`)
**Best for:** Building the project from scratch, onboarding new developers

**What's inside:**
- 📋 Prerequisites and requirements
- 🔷 **Backend Tab** (Express.js + TypeScript + MongoDB)
  - Project setup & initialization
  - Database configuration
  - Google OAuth & JWT authentication
  - Express server setup
  - OpenAI chat integration
- 🟢 **Frontend Tab** (Next.js + React + Tailwind)
  - Next.js project setup
  - Authentication context
  - Chat interface components
  - Environment configuration
- 🚀 **Deployment Tab** (Google Cloud Run)
  - Pre-deployment checklist
  - Cloud Run deployment steps
- ✅ Comprehensive testing checklist

**Features:**
- Interactive tabs (Backend/Frontend/Deployment)
- Collapsible accordion sections for each step
- Syntax-highlighted code snippets with copy buttons
- Visual folder structure trees
- Interactive checklists
- Command examples with proper formatting

**Open in browser:** Simply double-click the file or open with any web browser.

---

## 🎯 How to Use These Docs

### For New Developers:
1. Start with **Architecture Overview** to understand the system
2. Follow **Build Guide** step-by-step to set up your environment
3. Use the testing checklists to verify everything works

### For Experienced Developers:
1. Skim **Architecture Overview** for technology stack
2. Jump to specific sections in **Build Guide** as needed
3. Reference API endpoints and environment variables

### For Project Managers:
1. Review **Architecture Overview** for technology decisions
2. Check deployment section for hosting requirements
3. Use as onboarding material for new team members

---

## 🌟 Key Features of These Docs

- **Beginner-Friendly**: Simple language with analogies
- **Visual**: Diagrams, flowcharts, color-coded sections
- **Interactive**: Tabs, accordions, collapsible sections
- **Mobile-Responsive**: Works on all screen sizes
- **Copy-Paste Ready**: All code snippets have copy buttons
- **Real Examples**: Uses actual code from the project

---

## 🎨 Color Coding

- **Blue** 🔷: Backend (Express.js, API, Server)
- **Green** 🟢: Frontend (Next.js, React, UI)
- **Orange** 🟠: Database (MongoDB, Storage)
- **Purple** 🟣: External Services (OpenAI, Google OAuth, Midtrans)

---

## 📖 Project Overview

**WorkAbroadly** is a full-stack web application helping Indonesian professionals prepare for working abroad (Japan & South Korea).

**Tech Stack:**
- Backend: Express.js 4.18.2 + TypeScript 5.3.3 + MongoDB 8.19.2
- Frontend: Next.js 16.0.0 + React 19.2.0 + Tailwind CSS 4.1.9
- Auth: Google OAuth 2.0 + Passport.js + JWT
- AI: OpenAI GPT-4 (Clara, Sora, Arlo personas)
- Payment: Midtrans (Indonesian market)

**Main Features:**
- AI-powered career coaching
- Cultural adaptation training
- Roleplay scenarios
- Credit-based system
- Multi-language support

---

## 🚀 Quick Start

```bash
# Backend
cd backend
npm install
npm run dev  # Runs on http://localhost:3010

# Frontend
cd frontend_new
npm install
npm run dev  # Runs on http://localhost:3000
```

---

## 📞 Support

For questions or issues:
1. Check the documentation first
2. Review code comments in actual source files
3. Test with the provided checklists

---

**Last Updated:** November 2024
**Documentation Version:** 1.0
**Project Status:** Ready for deployment
