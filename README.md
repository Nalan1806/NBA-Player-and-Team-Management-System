# 🏀 NBA Player and Team Management System

### 📘 DBMS Mini Project

---

## 📖 Overview
The **NBA Player and Team Management System** is a database management project designed to efficiently organize and maintain information about NBA teams, players, matches, and player performances.  
It demonstrates relational database concepts, normalization up to **Boyce–Codd Normal Form (BCNF)**, and the implementation of **triggers, procedures, and functions** for automation and consistency.

---

## 🎯 Objectives
- To design a structured database for managing NBA-related data.  
- To implement and demonstrate CRUD operations (Create, Read, Update, Delete).  
- To apply normalization concepts (up to BCNF) to eliminate redundancy.  
- To integrate triggers, procedures, and functions that enhance data integrity.  

---

## 🧩 Database Design

### **Entities**
1. **TEAM** – Stores team details such as team name, city, and coach.  
2. **PLAYER** – Contains player-specific information and the team they belong to.  
3. **MATCH** – Records match details and the teams involved.  
4. **PERFORMANCE** – Tracks player statistics for each match (points, assists, rebounds).

### **Relationships**
- **TEAM → PLAYER:** One-to-Many  
- **TEAM → MATCH:** Many-to-Many (represented via Team1ID and Team2ID in MATCH)  
- **PLAYER → PERFORMANCE:** One-to-Many  
- **MATCH → PERFORMANCE:** One-to-Many  

---

## 🧮 Normalization
All relations are normalized up to **BCNF**:
- Every non-trivial functional dependency has a candidate key as its determinant.  
- No partial or transitive dependencies exist.  
- Ensures minimal redundancy and maximum data consistency.  

---

## 🗄️ Database Schema (Relational Model)

| Table | Primary Key | Foreign Keys |
|--------|--------------|--------------|
| TEAM | TeamID | — |
| PLAYER | PlayerID | TeamID → TEAM(TeamID) |
| MATCH | MatchID | Team1ID, Team2ID → TEAM(TeamID) |
| PERFORMANCE | PerformanceID | PlayerID → PLAYER(PlayerID), MatchID → MATCH(MatchID) |

---

## ⚙️ SQL Components Implemented
- **Tables:** 4 (TEAM, PLAYER, MATCH, PERFORMANCE)  
- **Relationships:** 4  
- **Triggers:** 3  
- **Procedures:** 2  
- **Functions:** 1  
- **Exception Handling:** Implemented within stored procedures  

---

## 🧠 Sample Functionalities
- Add new players or matches  
- Update player or team information  
- Calculate average player performance  
- Automatically update team stats after match results  
- Prevent deletion of teams with active players  

---

## 💻 Tools & Technologies
- **DBMS:** MySQL / PostgreSQL (Supabase)  
- **Design Tools:** dbdiagram.io, Figma  
- **Editor:** Visual Studio Code  
- **Version Control:** Git & GitHub  

---

## 🚀 How to Run
1. Clone the repository:  
   ```bash
   git clone https://github.com/<your-username>/NBA-Player-and-Team-Management-System.git
   cd NBA-Player-and-Team-Management-System/sql
