<div align="center">
  <img src="public/globe.svg" alt="DevCom.io Logo" width="120" />
  <h1>DevCom.io</h1>
  <p><strong>A Premium Developer Social Networking & Collaboration Platform</strong></p>
  
  [![Next.js](https://img.shields.io/badge/Next.js-16.2-black?style=for-the-badge&logo=next.js)](https://nextjs.org/)
  [![React](https://img.shields.io/badge/React-19-blue?style=for-the-badge&logo=react)](https://react.dev/)
  [![TailwindCSS](https://img.shields.io/badge/Tailwind-v4-06B6D4?style=for-the-badge&logo=tailwind-css)](https://tailwindcss.com/)
  [![SQLite](https://img.shields.io/badge/SQLite-Local-003B57?style=for-the-badge&logo=sqlite)](https://sqlite.org/)
</div>

<br />

DevCom.io is a highly interactive, premium web application built specifically for developers, startups, and open-source contributors. It combines the functionality of modern platforms like Twitter-style feeds, LinkedIn-style professional networking, and Discord/WhatsApp-style real-time communication into a unified, desktop-like experience.

## ✨ Features

- 🔐 **Custom Authentication:** Secure, cookie-based JWT authentication with `jose` and `bcryptjs`.
- 🗄️ **Local SQLite Database:** Blazing fast, self-contained database powered by `better-sqlite3`.
- 📱 **Premium Desktop-like UI:** Extensive use of glassmorphism, smooth animations (GSAP), and Lenis smooth scrolling.
- 💬 **Global Portals:** Chat portals and notification panels available across all routes.
- 🤖 **AI Integration:** Built-in AI assistant using the Google Gemini 1.5 Flash model.
- 🚀 **Next.js App Router:** Server actions, optimized layouts, and Turbopack for rapid development.

---

## 🏛️ System Architecture & Design

The application follows a modern monolithic architecture utilizing Next.js Server Components and Server Actions to interact directly with a local SQLite database.

```mermaid
graph TD
    %% Client Tier
    subgraph Client [Client Tier Browser]
        UI[UI Components]
        GSAP[GSAP Animations]
        Zustand[Zustand Global Store]
        Lenis[Lenis Smooth Scroll]
    end

    %% Application Tier
    subgraph AppTier [Next.js Application Tier Node.js]
        ServerComponents[Server Components SSR]
        ServerActions[Server Actions API]
        AuthGuard[Auth Guard Middleware]
        GeminiClient[Google Gemini SDK]
    end

    %% Data Tier
    subgraph DataTier [Data Tier Local]
        SQLite[(SQLite Database better-sqlite3)]
        FS[Local File System]
    end

    %% External APIs
    subgraph External [External Services]
        GeminiAPI[Google Gemini API]
    end

    %% Connections
    UI <-->|State| Zustand
    UI <-->|React Server Components| ServerComponents
    UI -->|Form Submissions| ServerActions
    
    ServerComponents --> AuthGuard
    ServerActions -->|Read/Write| SQLite
    ServerActions -->|JWT Cookies| UI
    
    Zustand --> ServerActions
    
    UI <-->|Chat Prompts| GeminiClient
    GeminiClient <-->|REST| GeminiAPI
    
    %% Styling
    classDef client fill:#f9f9ff,stroke:#6366f1,stroke-width:2px,color:#000
    classDef server fill:#f0fdf4,stroke:#10b981,stroke-width:2px,color:#000
    classDef db fill:#fffbeb,stroke:#f59e0b,stroke-width:2px,color:#000
    classDef external fill:#fef2f2,stroke:#ef4444,stroke-width:2px,color:#000
    
    class UI,GSAP,Zustand,Lenis client
    class ServerComponents,ServerActions,AuthGuard server
    class SQLite,FS db
    class GeminiAPI external
```

---

## 📂 Project Structure

```text
DevCom.io/
├── data/                      # Local SQLite database files (devcom.db)
├── public/                    # Static assets
├── src/
│   ├── app/                   # Next.js App Router routes
│   │   ├── actions/           # Server Actions (Auth, DB logic)
│   │   ├── admin/             # Admin moderation panel
│   │   ├── auth/              # Animated Login/Signup page
│   │   ├── globals.css        # Global Tailwind CSS & custom utilities
│   │   ├── layout.tsx         # Root layout with providers & AuthGuard
│   │   └── page.tsx           # Main Feed & Dashboard
│   ├── components/            # Reusable UI components
│   │   ├── chat/              # Chat Portal & Gemini integration
│   │   ├── feed/              # Feed posts & cards
│   │   ├── layout/            # Sidebar, TopNav, AppShell
│   │   └── providers/         # Global state & Smooth scroll providers
│   └── lib/                   # Utilities & Configuration
│       ├── db.ts              # better-sqlite3 configuration & table init
│       ├── gemini.ts          # Google AI SDK configuration
│       ├── store.ts           # Zustand global state manager
│       └── utils.ts           # Tailwind merge & styling utilities
└── package.json               # Dependencies & scripts
```

---

## 🛠️ Tech Stack

- **Framework:** [Next.js 16 (App Router)](https://nextjs.org/)
- **Language:** [TypeScript](https://www.typescriptlang.org/)
- **Styling:** [Tailwind CSS v4](https://tailwindcss.com/)
- **Database:** [SQLite (better-sqlite3)](https://github.com/WiseLibs/better-sqlite3)
- **Authentication:** Custom JWT via `jose` and `bcryptjs`
- **State Management:** [Zustand](https://zustand-demo.pmnd.rs/)
- **Animations:** [GSAP](https://gsap.com/) & [Lenis](https://lenis.studiofreight.com/)
- **Icons:** [Lucide React](https://lucide.dev/)

---

## 🚀 Getting Started

### Prerequisites
Make sure you have Node.js (v18+) installed.

### Installation

1. **Clone the repository** (if you haven't already):
   ```bash
   git clone https://github.com/ahanaporel096/DevCom.io.git
   cd DevCom.io
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Configure Environment Variables:**
   Create a `.env.local` file in the root directory and add your Google Gemini API key (for the AI Chatbot feature):
   ```env
   NEXT_PUBLIC_GOOGLE_AI_KEY=your_gemini_api_key_here
   JWT_SECRET=a_super_secret_string_for_auth
   ```

4. **Run the development server:**
   ```bash
   npm run dev
   ```

5. **Open the App:**
   Navigate to [http://localhost:3000](http://localhost:3000) in your browser. The SQLite database (`devcom.db`) will automatically initialize and create tables on the first run.

---

## 🛡️ License

This project is proprietary and confidential. Unauthorized copying of this file, via any medium, is strictly prohibited unless authorized by the author.
