# Music Catalog Schema Documentation

## 1. Overview

This document describes the music catalog portion of the Chinook database used in the Music Store Sales Analysis project.

The schema covers music-related entities such as artists, albums, tracks, genres, media types, and playlists. It documents the structure and relationships between these tables using primary keys and foreign keys.

**Database:** Chinook  
**DBMS:** PostgreSQL  
**Schema:** `public`

---

## 2. Tables Included

The music catalog consists of the following seven tables:

| Table | Description |
|---|---|
| `artist` | Stores artist information. |
| `album` | Stores album titles and their associated artists. |
| `track` | Stores individual music tracks and their attributes. |
| `genre` | Stores music genre categories. |
| `media_type` | Stores different media formats and types. |
| `playlist` | Stores playlist information. |
| `playlist_track` | Connects playlists with tracks. |

---

## 3. Table Structures

### 3.1 Artist

Stores artist information.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `artist_id` | integer | No | Primary Key |
| `name` | character varying | Yes | — |

**Primary Key:** `artist_id`

**Notes:**
- Each artist is uniquely identified by `artist_id`.
- Artist names can be NULL according to the database schema.

### 3.2 Album

Stores album information and associates each album with an artist.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `album_id` | integer | No | Primary Key |
| `title` | character varying | No | — |
| `artist_id` | integer | No | Foreign Key |

**Primary Key:** `album_id`

**Foreign Key:**
- `artist_id` → `artist.artist_id`

**Notes:**
- Each album belongs to exactly one artist through `artist_id`.
- Album titles are required.
- An artist can have multiple albums.

### 3.3 Track

Stores individual track information, including its album, media type, genre, composer, duration, file size, and price.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `track_id` | integer | No | Primary Key |
| `name` | character varying | No | — |
| `album_id` | integer | Yes | Foreign Key |
| `media_type_id` | integer | No | Foreign Key |
| `genre_id` | integer | Yes | Foreign Key |
| `composer` | character varying | Yes | — |
| `milliseconds` | integer | No | — |
| `bytes` | integer | Yes | — |
| `unit_price` | numeric | No | — |

**Primary Key:** `track_id`

**Foreign Keys:**
- `album_id` → `album.album_id`
- `media_type_id` → `media_type.media_type_id`
- `genre_id` → `genre.genre_id`

**Notes:**
- Each track is uniquely identified by `track_id`.
- A track must have a name, media type, duration, and unit price.
- Album and genre associations are optional because their foreign key columns allow NULL values.
- Composer and file size are optional fields.
- Each track must reference exactly one media type.

### 3.4 Genre

Stores genre categories associated with tracks.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `genre_id` | integer | No | Primary Key |
| `name` | character varying | Yes | — |

**Primary Key:** `genre_id`

**Notes:**
- Genres are uniquely identified by `genre_id`.
- Genre names may be NULL.
- One genre can be associated with multiple tracks.

### 3.5 Media Type

Stores media format/type information for tracks.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `media_type_id` | integer | No | Primary Key |
| `name` | character varying | Yes | — |

**Primary Key:** `media_type_id`

**Notes:**
- Each media type is uniquely identified by `media_type_id`.
- Media type names may be NULL.
- One media type can be associated with multiple tracks.

### 3.6 Playlist

Stores playlist information.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `playlist_id` | integer | No | Primary Key |
| `name` | character varying | Yes | — |

**Primary Key:** `playlist_id`

**Notes:**
- Each playlist is uniquely identified by `playlist_id`.
- Playlist names may be NULL.
- A playlist can contain multiple tracks through the `playlist_track` table.

### 3.7 Playlist Track

Associates tracks with playlists and implements the many-to-many relationship between playlists and tracks.

| Column | Data Type | Nullable | Key |
|---|---|---|---|
| `playlist_id` | integer | No | Composite Primary Key, Foreign Key |
| `track_id` | integer | No | Composite Primary Key, Foreign Key |

**Composite Primary Key:**
- `playlist_id`
- `track_id`

**Foreign Keys:**
- `playlist_id` → `playlist.playlist_id`
- `track_id` → `track.track_id`

**Notes:**
- A playlist can contain multiple tracks.
- A track can belong to multiple playlists.
- The composite primary key prevents the same track from being added more than once to the same playlist.
- Both foreign key columns are mandatory.

---

## 4. Primary Key Summary

| Table | Primary Key |
|---|---|
| `artist` | `artist_id` |
| `album` | `album_id` |
| `track` | `track_id` |
| `genre` | `genre_id` |
| `media_type` | `media_type_id` |
| `playlist` | `playlist_id` |
| `playlist_track` | `playlist_id`, `track_id` |

---

## 5. Foreign Key Relationships

| Child Table | Foreign Key Column | Referenced Table | Referenced Column |
|---|---|---|---|
| `album` | `artist_id` | `artist` | `artist_id` |
| `track` | `album_id` | `album` | `album_id` |
| `track` | `genre_id` | `genre` | `genre_id` |
| `track` | `media_type_id` | `media_type` | `media_type_id` |
| `playlist_track` | `playlist_id` | `playlist` | `playlist_id` |
| `playlist_track` | `track_id` | `track` | `track_id` |

---

## 6. Relationship Overview

- **Artist → Album:** One artist can have multiple albums. Each album references exactly one artist.
- **Album → Track:** One album can contain multiple tracks. A track can optionally reference one album.
- **Genre → Track:** One genre can be associated with multiple tracks. A track can optionally reference one genre.
- **Media Type → Track:** One media type can be associated with multiple tracks. Each track must reference one media type.
- **Playlist ↔ Track:** Many-to-many relationship implemented through the `playlist_track` table.

---

## 7. Schema Relationship Diagram

The following ER diagram illustrates the relationships between the seven music catalog tables in the Chinook database.

```mermaid
erDiagram
    ARTIST ||--o{ ALBUM : has
    ALBUM o|--o{ TRACK : contains
    GENRE o|--o{ TRACK : categorizes
    MEDIA_TYPE ||--o{ TRACK : defines
    PLAYLIST ||--o{ PLAYLIST_TRACK : contains
    TRACK ||--o{ PLAYLIST_TRACK : included_in

    ARTIST {
        integer artist_id PK
        varchar name
    }

    ALBUM {
        integer album_id PK
        varchar title
        integer artist_id FK
    }

    TRACK {
        integer track_id PK
        varchar name
        integer album_id FK
        integer media_type_id FK
        integer genre_id FK
        varchar composer
        integer milliseconds
        integer bytes
        numeric unit_price
    }

    GENRE {
        integer genre_id PK
        varchar name
    }

    MEDIA_TYPE {
        integer media_type_id PK
        varchar name
    }

    PLAYLIST {
        integer playlist_id PK
        varchar name
    }

    PLAYLIST_TRACK {
        integer playlist_id PK, FK
        integer track_id PK, FK
    }
```

**Relationship explanation:**

- Artist to Album: One-to-many.
- Album to Track: Optional one-to-many.
- Genre to Track: Optional one-to-many.
- Media Type to Track: One-to-many.
- Playlist to Track: Many-to-many through `playlist_track`.

---

## 8. Record Counts

The following counts were retrieved from the PostgreSQL database during schema exploration.

| Table | Record Count |
|---|---:|
| `artist` | 275 |
| `album` | 347 |
| `track` | 3,503 |
| `genre` | 25 |
| `media_type` | 5 |
| `playlist` | 18 |
| `playlist_track` | 8,715 |
| **Total** | **12,888** |

*Note: These counts represent the database at the time of inspection and may change if the data is modified.*

---

## 9. Analytical Relevance

These tables provide the foundation for music catalog analysis and SQL practice.

They can be used to investigate:

- Track distribution by genre.
- Album counts by artist.
- Artists with the largest music catalogs.
- Track duration analysis.
- Average track price.
- Media type distribution.
- Playlist composition.
- Tracks appearing in multiple playlists.
- Genre-wise catalog comparisons.

The catalog tables can also be joined with the sales tables (`invoice` and `invoice_line`) to analyze music sales performance and revenue.

---

## 10. Schema Exploration Summary

The Chinook music catalog schema contains seven tables organized around artists, albums, tracks, genres, media types, and playlists.

The `track` table is the central entity for catalog-level analysis, connecting to albums, genres, and media types. The `playlist_track` table provides the bridge between playlists and tracks through a composite primary key.

Understanding these relationships will help build accurate SQL queries for aggregation, joins, subqueries, CTEs, and window functions in later stages of the Music Store Sales Analysis project.