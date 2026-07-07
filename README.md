# StreamDB — Music Streaming Platform Database

StreamDB is a relational database designed to power a music streaming platform (similar to Spotify or Apple Music). It manages user subscriptions, artist portfolios, album catalogs, playlist tracks, streaming history, and targeted advertisement injections.

---

## 1. Database Architecture & Key Subsystems

The database is divided into four logical subsystems to support core streaming operations:

1. **User & Subscription Billing**:
   * `"User"`: Stores user profiles (free, premium, admin).
   * `Subscription_Plan`: Manages plan definitions (price, ad-support settings, ad-threshold limits).
   * `Payment`: Holds historical billing records.
   * `Subscribed_To`: Tracks current active subscriptions (PK: `{user_id, plan_id}`).
2. **Music Catalog**:
   * `Artist`: Portfolios of singers/musicians.
   * `Label`: Distribution record labels.
   * `Album`: Album details (connected to a primary `Artist`).
   * `Song`: Individual tracks (each belonging to at most one `Album`).
   * `Genre`: Hierarchy-supported music categories.
3. **User Engagement & Curation**:
   * `Playlist` & `Playlist_Songs`: User-created track compilations (Many-to-Many).
   * `Following`: Tracks users following specific artists (Many-to-Many).
   * `Review`: User comments and ratings (1–5) on songs.
4. **Playback & Ads Engine**:
   * `Playback_History`: Time-series log of all plays.
   * `listening`: Maps playbacks to registered users.
   * `Unlogged_User`: Tracks guest playbacks from anonymous sessions.
   * `Advertisement` & `Targeting`: Manages ad companies and genre targeting.
   * `Ad_Injection`: Stores exact points in a playback when ads are played.

---

## 2. Relational Schema Diagram (Mermaid)

This diagram shows all 21 tables, columns, primary keys, foreign keys, and relations.

```mermaid
erDiagram
    Subscription_Plan ||--o{ Payment : "plan_id"
    Subscription_Plan ||--o{ Subscribed_To : "plan_id"

    User ||--o{ Playlist : "user_id"
    User ||--o{ Payment : "user_id"
    User ||--o{ Subscribed_To : "user_id"
    User ||--o{ Following : "user_id"
    User ||--o{ Review : "user_id"
    User ||--o{ listening : "user_id"

    Label ||--o{ Artist : "label_id"
    Artist ||--o{ Album : "artist_id"
    Artist ||--o{ Sung_By : "artist_id"
    Artist ||--o{ Following : "artist_id"

    Album ||--o{ Song : "album_id"
    Song ||--o{ Sung_By : "song_id"
    Song ||--o{ Playlist_Songs : "song_id"
    Song ||--o{ Classification : "song_id"
    Song ||--o{ Review : "song_id"
    Song ||--o{ Playback_History : "song_id"
    Song ||--o{ Unlogged_User : "song_id"

    Genre ||--o{ Classification : "genre_id"
    Genre ||--o{ Targeting : "genre_id"
    Genre ||--o{ Genre_Hierarchy : "parent_genre_id"
    Genre ||--o{ Genre_Hierarchy : "child_genre_id"

    Playlist ||--o{ Playlist_Songs : "playlist_id"

    Advertisement ||--o{ Targeting : "ad_id"
    Advertisement ||--o{ Ad_Injection : "ad_id"

    Playback_History ||--o{ listening : "playback_id"
    Playback_History ||--o{ Ad_Injection : "playback_id"

    Guest_Session ||--o{ Unlogged_User : "session_id"

    Subscription_Plan {
        int plan_id PK
        int plan_time
        varchar currency
        numeric price
        numeric amount
        varchar country
        boolean ad_supported
        int ad_threshold
    }
    User {
        int user_id PK
        varchar user_name
        varchar password_hash
        varchar email
        varchar country
        varchar user_type
        timestamp registration_date
    }
    Label {
        int label_id PK
        varchar label_name
        varchar country
        varchar address
        int start_year
    }
    Artist {
        int artist_id PK
        varchar name
        varchar country
        int debut_year
        int label_id FK
    }
    Genre {
        int genre_id PK
        varchar name
    }
    Song {
        int song_id PK
        varchar title
        int duration
        int album_id FK
    }
    Album {
        int album_id PK
        varchar name
        int release_year
        varchar edition
        int artist_id FK
    }
    Advertisement {
        int ad_id PK
        varchar company_name
        int duration
    }
    Guest_Session {
        int session_id PK
        varchar ip_address
        varchar country
        timestamp start_time
        timestamp end_time
    }
    Playlist {
        int playlist_id PK
        varchar playlist_name
        timestamp created_date
        int user_id FK
    }
    Payment {
        int payment_id PK
        varchar payment_mode
        numeric amount
        timestamp payment_date
        int user_id FK
        int plan_id FK
    }
    Subscribed_To {
        int user_id PK
        int plan_id PK
        int payment_id FK
        date start_date
    }
    Playback_History {
        int playback_id PK
        timestamp timestamp
        int song_id FK
    }
    listening {
        int playback_id PK
        int user_id PK
    }
    Following {
        int user_id PK
        int artist_id PK
    }
    Sung_By {
        int song_id PK
        int artist_id PK
    }
    Playlist_Songs {
        int playlist_id PK
        int song_id PK
    }
    Classification {
        int song_id PK
        int genre_id PK
    }
    Review {
        int user_id PK
        int song_id PK
        text comment
        int rating
    }
    Targeting {
        int ad_id PK
        int genre_id PK
    }
    Unlogged_User {
        int session_id PK
        int song_id PK
    }
    Ad_Injection {
        int playback_id PK
        int ad_id PK
        timestamp trigger_time PK
    }
    Genre_Hierarchy {
        int parent_genre_id PK
        int child_genre_id PK
    }
```

---

## 3. Important Tables & Their Definitions

Below are key operational tables defining constraints, keys, and relational properties:

### 3.1 `User`
Stores client profiles. Uniquely identified by `user_id`. `email` is defined as a candidate key (Unique Constraint).
* **Checks**: `user_type` is constrained to `'free'`, `'premium'`, or `'admin'`.
* **Primary Key**: `user_id`

### 3.2 `Subscribed_To`
Represents users' current active subscription state. 
* **Composite Primary Key**: `(user_id, plan_id)` - prevents a user from subscribing to the same plan twice simultaneously.
* **Foreign Key**: `payment_id` is a unique reference to `Payment`, enforcing that each subscription is backed by exactly one valid payment transaction.

### 3.3 `Song`
Stores individual tracks. Belongs to an optional `Album` (represented by `album_id`).
* **Foreign Key**: `album_id REFERENCES Album` with `ON DELETE SET NULL`. If an album is deleted, the songs are preserved in the catalog as singles instead of cascading out.

### 3.4 `Playback_History` & `listening`
Rather than a single unified table, playback telemetry is decomposed to isolate structural keys:
* `Playback_History`: Logs playing event timings and song links.
* `listening`: A junction table linking `Playback_History(playback_id)` to `User(user_id)` to track who listened to the song.

### 3.5 `Ad_Injection`
Connects playbacks with advertisement slots.
* **Composite Primary Key**: `(playback_id, ad_id, trigger_time)` - using `trigger_time` as a PK component allows the engine to inject the same ad multiple times (e.g., pre-roll and mid-roll) within a single song playback.

---

## 4. Normalization Proofs

The StreamDB schema is designed to prevent insertion, deletion, and modification anomalies. Every table strictly adheres to **Boyce-Codd Normal Form (BCNF)**.

### Normal Form Definitions
* **1NF**: Atomic attributes, rows uniquely identified.
* **2NF**: Satisfies 1NF, and no non-prime attribute is partially dependent on any candidate key.
* **3NF**: Satisfies 2NF, and no non-prime attribute is transitively dependent on any candidate key.
* **BCNF**: For every non-trivial functional dependency $X \rightarrow Y$, the determinant $X$ is a superkey.

### Normalization Proof Samples

#### 1. `Song` Table Proof
* **Primary Key**: `song_id`
* **Non-prime Attributes**: `title`, `duration`, `album_id`
* **Functional Dependency**: `song_id → title, duration, album_id`
* **Proof**:
  1. **1NF**: All attributes are atomic integers and strings.
  2. **2NF**: The PK consists of a single attribute (`song_id`), making partial dependencies impossible.
  3. **3NF**: No transitive dependency exists. The foreign key `album_id` does not functionally determine song details (`title`, `duration`) because an album can contain many different songs.
  4. **BCNF**: The only determinant is `song_id`, which is the primary (super) key.

#### 2. `Subscribed_To` Table Proof
* **Candidate Keys**: `{(user_id, plan_id)}`, `{payment_id}`
* **Functional Dependencies**:
  * `(user_id, plan_id) → payment_id, start_date`
  * `payment_id → user_id, plan_id, start_date`
* **Proof**:
  1. **1NF**: Attributes are atomic.
  2. **2NF**: No partial dependency exists (neither `user_id` nor `plan_id` alone determines the payment details or start date).
  3. **3NF**: There are no transitive dependencies between non-prime attributes.
  4. **BCNF**: In both FDs, the left-hand side is a superkey. Therefore, the table is in BCNF.

---

## 5. Performance Optimizations (Indexes)

To support low-latency querying under heavy read operations, the database employs physical indexes:

* `idx_user_email` on `"User"(email)`: Speeds up profile lookup queries during user authentication.
* `idx_song_title` on `Song(title)`: Optimizes user searches for titles and prefixes.
* `idx_playback_time` on `Playback_History(timestamp)`: Optimizes real-time metrics, analytics generation, and daily/monthly active charts.
* `idx_playback_user` on `listening(user_id)`: Speeds up retrieval of individual users' playing history.
* `idx_payment_user` on `Payment(user_id)`: Accelerates billing history page rendering for customers.

---

## 6. How to Deploy the Database

### Prerequisites
* PostgreSQL 12 or higher.

### Step 1: Create Schema and Tables
Run the DDL setup script to define the database structures:
```bash
psql -U <username> -d <dbname> -f DDL_SQL.txt
```

### Step 2: Populate Staging and Catalog Data
Run the insertion script to populate plans, catalog data, metadata updates, and telemetry history:
```bash
psql -U <username> -d <dbname> -f INSERT_DATA.txt
```
*(Note: `INSERT_DATA.txt` uses a temporary staging table to decompose playback records and automatically synchronizes serial sequences at the end of execution to prevent key conflicts).*
