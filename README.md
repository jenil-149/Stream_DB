# StreamDB

Minimal, normalized **PostgreSQL 12+** relational database for a music streaming platform.  
**21 tables · 1 view (`user_effective_tier`) · Lowercase `snake_case` · Real-world seed dataset**

---

## Subsystems

1. **Billing & Subscriptions**: `users`, `subscription_plans`, `payments`, `subscriptions`, `user_effective_tier` (view)
2. **Music Catalog**: `labels`, `artists`, `albums`, `songs`, `sung_by`, `genres`, `genre_hierarchy`, `classification`
3. **Engagement & Curation**: `playlists`, `playlist_songs`, `following`, `reviews`
4. **Playback & Ads**: `guest_sessions`, `playback_events`, `advertisements`, `ad_targeting`, `ad_injections`

---

## ER Diagram (Mermaid)

```mermaid
erDiagram
    subscription_plans ||--o{ payments : "plan_id"
    subscription_plans ||--o{ subscriptions : "plan_id"
    users ||--o{ payments : "user_id"
    users ||--o{ subscriptions : "user_id"
    payments ||--o| subscriptions : "payment_id,user_id,plan_id"

    users ||--o{ playlists : "user_id"
    users ||--o{ following : "user_id"
    users ||--o{ reviews : "user_id"
    users ||--o{ playback_events : "user_id"
    guest_sessions ||--o{ playback_events : "guest_session_id"

    labels ||--o{ albums : "label_id"
    artists ||--o{ albums : "artist_id"
    artists ||--o{ sung_by : "artist_id"
    artists ||--o{ following : "artist_id"

    albums ||--o{ songs : "album_id"
    songs ||--o{ sung_by : "song_id"
    songs ||--o{ playlist_songs : "song_id"
    songs ||--o{ classification : "song_id"
    songs ||--o{ reviews : "song_id"
    songs ||--o{ playback_events : "song_id"

    genres ||--o{ classification : "genre_id"
    genres ||--o{ ad_targeting : "genre_id"
    genres ||--o{ genre_hierarchy : "parent_genre_id"
    genres ||--o{ genre_hierarchy : "child_genre_id"

    playlists ||--o{ playlist_songs : "playlist_id"
    advertisements ||--o{ ad_targeting : "ad_id"
    advertisements ||--o{ ad_injections : "ad_id"
    playback_events ||--o{ ad_injections : "playback_id"

    subscription_plans {
        int plan_id PK
        varchar plan_name
        int duration_value
        varchar duration_unit
        char currency
        numeric price
        char country_code
        boolean ad_supported
        int ad_threshold
        boolean is_active
    }
    users {
        int user_id PK
        varchar user_name
        varchar email UK
        varchar password_hash
        char country_code
        varchar role
        timestamptz registered_at
    }
    labels {
        int label_id PK
        varchar label_name UK
        char country_code
        varchar headquarters
        int founded_year
    }
    artists {
        int artist_id PK
        varchar name
        char country_code
        int debut_year
    }
    genres {
        int genre_id PK
        varchar name UK
    }
    genre_hierarchy {
        int parent_genre_id PK,FK
        int child_genre_id PK,FK
    }
    albums {
        int album_id PK
        varchar name
        int release_year
        varchar edition
        int artist_id FK
        int label_id FK
    }
    songs {
        int song_id PK
        varchar title
        int duration_sec
        int album_id FK
        int track_number
        int release_year
        varchar language
        boolean is_explicit
    }
    sung_by {
        int song_id PK,FK
        int artist_id PK,FK
        varchar role PK
    }
    classification {
        int song_id PK,FK
        int genre_id PK,FK
    }
    playlists {
        int playlist_id PK
        varchar playlist_name
        varchar visibility
        timestamptz created_at
        int user_id FK
    }
    playlist_songs {
        int playlist_id PK,FK
        int song_id PK,FK
        int position UK
        timestamptz added_at
    }
    following {
        int user_id PK,FK
        int artist_id PK,FK
        timestamptz followed_at
    }
    reviews {
        int user_id PK,FK
        int song_id PK,FK
        smallint rating
        text comment
        timestamptz created_at
    }
    payments {
        bigint payment_id PK
        int user_id FK
        int plan_id FK
        numeric amount
        char currency
        varchar payment_mode
        varchar status
        varchar provider_ref UK
        timestamptz paid_at
    }
    subscriptions {
        bigint subscription_id PK
        int user_id FK
        int plan_id FK
        bigint payment_id UK,FK
        date start_date
        date end_date
        varchar status
        boolean auto_renew
    }
    guest_sessions {
        bigint session_id PK
        inet ip_address
        char country_code
        timestamptz started_at
        timestamptz ended_at
    }
    playback_events {
        bigint playback_id PK
        int song_id FK
        int user_id FK
        bigint guest_session_id FK
        timestamptz played_at
        int listened_sec
        boolean completed
    }
    advertisements {
        int ad_id PK
        varchar company_name
        varchar title
        int duration_sec
        boolean is_active
    }
    ad_targeting {
        int ad_id PK,FK
        int genre_id PK,FK
    }
    ad_injections {
        bigint injection_id PK
        bigint playback_id FK
        int ad_id FK
        int offset_seconds
        timestamptz injected_at
    }
```

---

## Design Decisions

| Decision | Explanation |
| :--- | :--- |
| `users` table in lowercase `snake_case` | Avoids quoting the reserved SQL keyword `user` and keeps naming consistent across the schema. |
| `user_effective_tier` view | Derives each user's free or premium status from active subscriptions so tier state never falls out of sync. |
| Explicit `plan_name`, `duration_unit`, and `is_active` | Clarifies billing cycle units, stores a single plan price, and lets retired plans remain referenced by past invoices. |
| Conditional `CHECK` on `ad_supported` and `ad_threshold` | Requires a positive ad threshold for ad-supported plans and `NULL` for ad-free plans. |
| Composite FK `subscriptions → payments(payment_id, user_id, plan_id)` | Guarantees every subscription references a payment made by the same user for the same plan. |
| Surrogate PK with partial unique index on `subscriptions` | Supports subscription renewals over time while allowing at most one active subscription per user. |
| Unified `playback_events` table | Handles both registered users and guest sessions in one table, supporting replays and ad injections for both. |
| Exclusive arc `CHECK` on `playback_events` | Ensures each playback belongs to either a registered user or a guest session, never both or neither. |
| `label_id` on `albums` | Tracks the releasing label per album since artists can release music under different labels over time. |
| `ON DELETE RESTRICT` on `payments`, `albums`, and `playback_events` | Protects billing records, catalog entries, and playback analytics from accidental deletion. |
| `position`, `visibility`, `role`, `offset_seconds`, `listened_sec`, `completed` | Captures playlist ordering, privacy, featured credits, ad timing, and skip vs. full-play metrics. |
| `CHECK (parent_genre_id <> child_genre_id)` on `genre_hierarchy` | Prevents a genre from being listed as its own parent. |
| `LOWER(email)` unique index and FK indexes | Enforces case-insensitive email uniqueness and accelerates common joins and lookups. |
| `TIMESTAMPTZ`, `INET`, `CHAR(2)`/`CHAR(3)`, and `BIGINT` identity | Uses timezone-aware timestamps, native IP storage, ISO country/currency codes, and scalable primary keys. |

---

## Seed Data Summary (`seed.sql`)

* **Catalog**: 12 real labels · 30 artists · 28 albums · 64 songs (incl. singles) · 20 genres (14 hierarchy edges)
* **Users & Billing**: 40 users (10 countries) · 12 plans (6 currencies) · 31 payments · 29 subscriptions (active, expired, canceled, renewals)
* **Engagement**: 16 playlists (incl. 1 empty) · 99 follows · 46 reviews
* **Telemetry & Ads**: 25 guest sessions · 1,260 playback events (6 months, skips & full plays, guest replays) · 12 ads · 150 targeted ad injections (free/guest only)

**Example queries supported:** top songs/artists by country or month, skip vs. completion rate, recursive genre rollups, revenue by currency & plan status, churn/renewal tracking, featured artist networks, empty playlist detection, and ad-injection reach.

---

## Quick Start

```bash
psql -U <username> -d <dbname> -f schema.sql
psql -U <username> -d <dbname> -f seed.sql
```
