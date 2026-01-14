# Athlete Management System Database

This repository contains the full SQL implementation for the **Athlete Management System**, a relational database designed to manage collegiate athletes, teams, scholarships, contracts, games, and performance analytics.

The system supports **NIL-related contracts**, scholarship tracking, team performance analysis, and automated data consistency through stored procedures and triggers.

---

## Technologies Used
- **MySQL 8.0**
- InnoDB storage engine
- UTF-8 (`utf8mb4`) character set
- Stored Procedures
- Triggers
- Relational Constraints (Primary Keys & Foreign Keys)

---

## Database Overview

### Core Entities
- **College** – Universities and institutions
- **SportsTeam** – Teams by sport, division, and conference
- **Player** – Athlete personal and roster information
- **Scholarship** – Athletic scholarship tracking
- **Contract** – NIL-related contracts
- **BusinessContract** – Sponsorship and business agreements
- **EndorsementContract** – Brand endorsements
- **LicensingAgreements** – Licensing and royalty contracts
- **Game** – Scheduled and completed games
- **GameStatistics** – Player performance metrics per game

All relationships are enforced using **foreign key constraints** to ensure data integrity.

---

## Stored Procedures

### Parameterized Procedures
These procedures accept inputs to dynamically retrieve data:

- `GetActiveScholarshipsByCollege`
- `GetPlayerGameStatistics`
- `GetActiveContractsByType`

Each procedure includes **business justification comments** explaining real-world use cases.

---

### Analytical & Reporting Procedures
The database includes **10 fixed SELECT stored procedures** to support analytics and decision-making, including:

- Business partner contract summaries
- Scholarship investment efficiency
- Team and conference performance analysis
- Player efficiency and impact metrics
- Contract trend analysis and expiration tracking

These procedures demonstrate advanced SQL usage such as:
- Aggregations
- Conditional logic
- Joins across multiple entities
- Subqueries and CASE statements

---

## Triggers

### Implemented Triggers
1. **UpdatePlayerStartingStatus**
   - Automatically updates a player's starting status based on performance ratings.

2. **UpdateGameResult**
   - Dynamically determines game outcomes using aggregated player performance data.

These triggers help maintain **data consistency and automation** without manual intervention.

---

## How to Run the Database

### Using MySQL Workbench
1. Open MySQL Workbench
2. Create a new connection
3. Open the SQL file in this repository
4. Execute the entire script

### Using Command Line
```bash
mysql -u root -p < DB4-athletemgmtsystem.sql
