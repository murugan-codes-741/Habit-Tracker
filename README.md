# 📈 Consistency Wins — Custom Habit Tracker

Consistency Wins is a premium, full-stack habit tracking application designed to mirror a spreadsheet-style checksheet in a sleek, dark-themed dashboard. Built using a modern React + Tailwind frontend and a lightweight Express backend, it integrates direct SQLite database persistence, monthly overview trend charts, weekly aggregate consistency ratios, and a midnight cron task that calculates a habit success leaderboard.

---

## 📸 Screenshots

| Dashboard Overview | Spreadsheet Checksheet & Live Clock |
| :---: | :---: |
| ![Dashboard Mockup](https://raw.githubusercontent.com/placeholder-mockups/habittracker-overview.png) | ![Spreadsheet Grid](https://raw.githubusercontent.com/placeholder-mockups/habittracker-spreadsheet.png) |
| *Premium Glassmorphism Panels & Recharts Analytics* | *Horizontal Scrolling Checklist with Custom Accents* |

---

## ✨ Features

- **Spreadsheet Checksheet Grid**: Interactive monthly spreadsheet layout with custom checks, date highlight indicators, and row hover enhancements.
- **In-Place Customization**: Custom habit renaming on-the-fly. Simply double-click any habit column header to edit and persist its name.
- **Motivational Analytics**:
  - **Monthly Consistency Ratio**: Dynamic calculation of average success rates.
  - **Area Chart**: Blue SVGs plotting day-to-day completion rate trends using Recharts.
  - **Weekly Summary Card**: Aggregated completion percentages for Weeks 1 to 5.
  - **Consistency Streak Tracker**: Tracks current consecutive streaks of 50%+ completed days.
- **Midnight Cron Leaderboard**: Background `node-cron` job executing daily at midnight to compile and cache habit success rankings based on historical data.
- **Responsive Flex Ordering**: Custom CSS grid order flow ensuring main checklists render first on mobile and sidebars place on the left on desktop.
- **Live Digital Clock**: Real-time header clock displaying local time with seconds.

---

## 🛠️ Technologies Used

### Frontend
- **React (Vite)**: Component-based UI rendering.
- **Tailwind CSS v4**: Ultra-modern utility-first styling with native CSS compilation.
- **Recharts**: Responsive SVG graphs.
- **Lucide React**: Clean vector iconography.

### Backend
- **Express.js (Node.js)**: REST API routes and static asset serving.
- **Node-Cron**: Background cron jobs.
- **Dotenv**: Environment configuration loader.

### Database & Devops
- **SQLite (`node:sqlite`)**: Node 24 native built-in database driver. No native compilation required.
- **Docker & Docker Compose**: Containerization and volume persistence.

---

## ⚙️ Environment Variables

Copy the template from `.env.example` to `.env` to customize your server port and database storage.

| Variable Name | Default Value | Description |
| :--- | :---: | :--- |
| `PORT` | `3001` | The port the Express application server binds to. |
| `DB_DIR` | *local server directory* | Folder directory where the SQLite database `habits.db` is stored. |
| `NODE_ENV` | `development` | Environment mode (`development` / `production`). |

---

## 🚀 Installation & Setup

### Prerequisites
- Node.js (v22.5.0+ or v24.0.0+ recommended for native `node:sqlite` support)
- Docker (optional, for containerization)

---

### Option 1: Using Docker (Recommended)
This option packages the built frontend assets and backend server into a single container:

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/your-username/consistency-wins.git
   cd consistency-wins
   ```

2. **Boot the Container**:
   ```bash
   docker-compose up -d --build
   ```

3. **Access the App**:
   Navigate to **[http://localhost:3001](http://localhost:3001)**. The SQLite database is safely persisted inside the `habit-tracker-db` Docker volume.

---

### Option 2: Local Development Setup

#### 1. Setup Backend:
```bash
cd server
npm install
npm run dev
```
*The server will initialize `habits.db` and start listening on [http://localhost:3001](http://localhost:3001).*

#### 2. Setup Frontend:
```bash
cd ../client
npm install
npm run dev
```
*Vite dev server will start hot-reloading on [http://localhost:5173](http://localhost:5173), proxying API requests to the backend.*

---

## 📖 Usage Instructions

1. **Checking Off Habits**: Click any checkbox corresponding to a habit and day. Your daily percentage, streak, and monthly average will recalculate instantly.
2. **Changing Months**: Use the navigation buttons (`<` and `>`) in the header to view and track logs for previous/future months.
3. **Renaming Habits**: Double-click any of the 10 habit headers, type a new name, and click the checkmark or press Enter to save.
4. **Triggering Leaderboard**: Click the refresh icon next to the **Habit Leaderboard** sidebar to manually recalculate rates instantly, or let the cron worker auto-update at midnight.
