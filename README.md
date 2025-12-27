# ShopFloor – Offline-First Field App (Intern Challenge)

A tiny, offline-first cross-platform mobile app built with **Flutter** that allows:
- **Operators** to capture machine downtime and maintenance on the shop floor (even without internet)
- **Supervisors** to review and acknowledge alerts

The app focuses on **robust offline behavior, clean data modeling, and simple UX**, rather than feature bloat.

---

## 🚀 Tech Stack

- **Flutter (Android target)**
- **State Management:** Riverpod
- **Local Storage:** SQLite (`sqflite`)
- **Connectivity Detection:** `connectivity_plus`
- **Auth (Mocked):** SharedPreferences
- **Offline Sync:** Local queue + auto-sync on reconnect

---

## 📱 Features (MVP)

### 1. Login (Mocked)
- Accepts any email
- Role selection: **Operator / Supervisor**
- Mock JWT + role persisted locally
- App reopens directly to Home (no re-login)

---

### 2. Home
- Lists machines with status chip (RUN / IDLE / OFF)
- Shows **pending sync badge** (e.g., `3 pending`)
- Tap a machine to view actions

---

### 3. Downtime (Operator)
- Start / End downtime
- Select reason from **2-level reason tree**
- Works fully **offline**
- Events are queued locally with `sync_status = pending`
- Prevents duplicate active downtime per machine

---

### 4. Maintenance (Operator)
- Simple checklist per machine
- Check / uncheck tasks
- Uses `completed_ts` to track Done vs Due
- Offline-capable with sync

---

### 5. Alerts (Supervisor)
- Simulated alert stream (local insert)
- Alert lifecycle:
- Stores who acted and when

---

### 6. Offline Sync (Hard Requirement)
- All offline actions are queued in SQLite
- **Pending badge** shows queue size
- Auto-sync triggers when internet reconnects
- Pending badge clears automatically after sync

---

## 🔌 Offline & Sync Design

- **Write-first locally** (SQLite)
- Each record includes:
- `tenant_id`
- `sync_status` (`pending` / `synced`)
- Connectivity listener detects network availability
- On reconnect:
- All pending records are marked as synced
- Simple, deterministic **last-write-wins** strategy

---

## 🧠 State Management Choice

**Riverpod** was chosen because:
- Clean separation of UI and business logic
- Easy provider invalidation after sync
- Minimal boilerplate
- Well-suited for offline-first apps

---

## ▶️ How to Run

### Prerequisites
- Flutter SDK (3.x)
- Android Emulator or physical device

### Steps

🧪 How to Test Offline Flow (Evaluator Checklist)

Launch app

Login as Operator

Turn Airplane Mode ON

Create:

2 downtime events

1 maintenance update

Go to Home → see 3 pending

Kill app

Reopen app → pending count remains

Turn Internet ON

Pending badge disappears automatically

✅ Confirms offline reliability + auto-sync
