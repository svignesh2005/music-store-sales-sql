\# Music Catalog Schema Documentation



\## 1. Overview



This document describes the music catalog portion of the Chinook database used in the Music Store Sales Analysis project.



The schema covers music-related entities such as artists, albums, tracks, genres, media types, and playlists. It also documents the relationships between these tables using primary keys and foreign keys.



\*\*Database:\*\* Chinook  

\*\*DBMS:\*\* PostgreSQL  

\*\*Schema:\*\* `public`



\---



\## 2. Tables Included



The music catalog consists of the following seven tables:



| Table | Description |

|---|---|

| `artist` | Stores artist information. |

| `album` | Stores album titles and their associated artists. |

| `track` | Stores individual music tracks and their attributes. |

| `genre` | Stores music genre categories. |

| `media\_type` | Stores the different media formats/types. |

| `playlist` | Stores playlist names. |

| `playlist\_track` | Connects playlists with tracks. |



\---



\## 3. Table Structures



\### 3.1 Artist



Stores artist information.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `artist\_id` | integer | No | Primary Key |

| `name` | character varying | Yes | — |



\*\*Primary Key:\*\* `artist\_id`



\*\*Notes:\*\*

\- Each artist is uniquely identified by `artist\_id`.

\- Artist names can be NULL according to the database schema.



\### 3.2 Album



Stores album information and associates each album with an artist.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `album\_id` | integer | No | Primary Key |

| `title` | character varying | No | — |

| `artist\_id` | integer | No | Foreign Key |



\*\*Primary Key:\*\* `album\_id`



\*\*Foreign Key:\*\*

\- `artist\_id` → `artist.artist\_id`



\*\*Notes:\*\*

\- Each album belongs to exactly one artist through `artist\_id`.

\- Album titles are required.

\- An artist can have multiple albums.



\### 3.3 Track



Stores individual track information, including its album, media type, genre, composer, duration, file size, and price.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `track\_id` | integer | No | Primary Key |

| `name` | character varying | No | — |

| `album\_id` | integer | Yes | Foreign Key |

| `media\_type\_id` | integer | No | Foreign Key |

| `genre\_id` | integer | Yes | Foreign Key |

| `composer` | character varying | Yes | — |

| `milliseconds` | integer | No | — |

| `bytes` | integer | Yes | — |

| `unit\_price` | numeric | No | — |



\*\*Primary Key:\*\* `track\_id`



\*\*Foreign Keys:\*\*

\- `album\_id` → `album.album\_id`

\- `media\_type\_id` → `media\_type.media\_type\_id`

\- `genre\_id` → `genre.genre\_id`



\*\*Notes:\*\*

\- Each track is uniquely identified by `track\_id`.

\- A track must have a name, media type, duration, and unit price.

\- Album and genre associations are optional because their foreign key columns allow NULL values.

\- Composer and file size are optional fields.

\- Each track must reference exactly one media type.



\### 3.4 Genre



Stores genre categories associated with tracks.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `genre\_id` | integer | No | Primary Key |

| `name` | character varying | Yes | — |



\*\*Primary Key:\*\* `genre\_id`



\*\*Notes:\*\*

\- Genres are uniquely identified by `genre\_id`.

\- Genre names may be NULL.

\- One genre can be associated with multiple tracks.



\### 3.5 Media Type



Stores media format/type information for tracks.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `media\_type\_id` | integer | No | Primary Key |

| `name` | character varying | Yes | — |



\*\*Primary Key:\*\* `media\_type\_id`



\*\*Notes:\*\*

\- Each media type is uniquely identified by `media\_type\_id`.

\- Media type names may be NULL.

\- One media type can be associated with multiple tracks.



\### 3.6 Playlist



Stores playlist information.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `playlist\_id` | integer | No | Primary Key |

| `name` | character varying | Yes | — |



\*\*Primary Key:\*\* `playlist\_id`



\*\*Notes:\*\*

\- Each playlist is uniquely identified by `playlist\_id`.

\- Playlist names may be NULL.

\- A playlist can contain multiple tracks through the `playlist\_track` table.



\### 3.7 Playlist Track



Associates tracks with playlists and implements the many-to-many relationship between playlists and tracks.



| Column | Data Type | Nullable | Key |

|---|---|---|---|

| `playlist\_id` | integer | No | Composite Primary Key, Foreign Key |

| `track\_id` | integer | No | Composite Primary Key, Foreign Key |



\*\*Composite Primary Key:\*\*

\- `playlist\_id`

\- `track\_id`



\*\*Foreign Keys:\*\*

\- `playlist\_id` → `playlist.playlist\_id`

\- `track\_id` → `track.track\_id`



\*\*Notes:\*\*

\- A playlist can contain multiple tracks.

\- A track can belong to multiple playlists.

\- The composite primary key prevents the same track from being added more than once to the same playlist.

\- Both foreign key columns are mandatory.



\---



\## 4. Primary Key Summary



| Table | Primary Key |

|---|---|

| `artist` | `artist\_id` |

| `album` | `album\_id` |

| `track` | `track\_id` |

| `genre` | `genre\_id` |

| `media\_type` | `media\_type\_id` |

| `playlist` | `playlist\_id` |

| `playlist\_track` | `playlist\_id`, `track\_id` |



\---



\## 5. Foreign Key Relationships



| Child Table | Foreign Key Column | Referenced Table | Referenced Column |

|---|---|---|---|

| `album` | `artist\_id` | `artist` | `artist\_id` |

| `track` | `album\_id` | `album` | `album\_id` |

| `track` | `genre\_id` | `genre` | `genre\_id` |

| `track` | `media\_type\_id` | `media\_type` | `media\_type\_id` |

| `playlist\_track` | `playlist\_id` | `playlist` | `playlist\_id` |

| `playlist\_track` | `track\_id` | `track` | `track\_id` |



\---



\## 6. Relationship Overview



\- \*\*Artist → Album:\*\* One artist can have multiple albums. Each album references exactly one artist.

\- \*\*Album → Track:\*\* One album can contain multiple tracks. A track can optionally reference one album.

\- \*\*Genre → Track:\*\* One genre can be associated with multiple tracks. A track can optionally reference one genre.

\- \*\*Media Type → Track:\*\* One media type can be associated with multiple tracks. Each track must reference one media type.

\- \*\*Playlist ↔ Track:\*\* Many-to-many relationship implemented through the `playlist\_track` table.



\---



\## 7. Schema Relationship Diagram



```mermaid

erDiagram

&#x20;   ARTIST ||--o{ ALBUM : has

&#x20;   ALBUM o|--o{ TRACK : contains

&#x20;   GENRE o|--o{ TRACK : categorizes

&#x20;   MEDIA\_TYPE ||--o{ TRACK : defines

&#x20;   PLAYLIST ||--o{ PLAYLIST\_TRACK : contains

&#x20;   TRACK ||--o{ PLAYLIST\_TRACK : included\_in



&#x20;   ARTIST {

&#x20;       integer artist\_id PK

&#x20;       varchar name

&#x20;   }



&#x20;   ALBUM {

&#x20;       integer album\_id PK

&#x20;       varchar title

&#x20;       integer artist\_id FK

&#x20;   }



&#x20;   TRACK {

&#x20;       integer track\_id PK

&#x20;       varchar name

&#x20;       integer album\_id FK

&#x20;       integer media\_type\_id FK

&#x20;       integer genre\_id FK

&#x20;       varchar composer

&#x20;       integer milliseconds

&#x20;       integer bytes

&#x20;       numeric unit\_price

&#x20;   }



&#x20;   GENRE {

&#x20;       integer genre\_id PK

&#x20;       varchar name

&#x20;   }



&#x20;   MEDIA\_TYPE {

&#x20;       integer media\_type\_id PK

&#x20;       varchar name

&#x20;   }



&#x20;   PLAYLIST {

&#x20;       integer playlist\_id PK

&#x20;       varchar name

&#x20;   }



&#x20;   PLAYLIST\_TRACK {

&#x20;       integer playlist\_id PK, FK

&#x20;       integer track\_id PK, FK

&#x20;   }

```



\---



\## 8. Record Counts



The following counts were retrieved from the PostgreSQL database during schema exploration.



| Table | Record Count |

|---|---:|

| `artist` | 275 |

| `album` | 347 |

| `track` | 3,503 |

| `genre` | 25 |

| `media\_type` | 5 |

| `playlist` | 18 |

| `playlist\_track` | 8,715 |

| \*\*Total\*\* | \*\*12,888\*\* |



\*Note: These counts represent the database at the time of inspection and may change if the data is modified.\*



\---



\## 9. Analytical Relevance



These tables provide the foundation for music catalog analysis and SQL practice.



They can be used to investigate:



\- Track distribution by genre.

\- Album counts by artist.

\- Artists with the largest music catalogs.

\- Track duration analysis.

\- Average track price.

\- Media type distribution.

\- Playlist composition.

\- Tracks appearing in multiple playlists.

\- Genre-wise catalog comparisons.



The catalog tables can also be joined with the sales tables (`invoice` and `invoice\_line`) to analyze music sales performance and revenue.



\---



\## 10. Schema Exploration Summary



The Chinook music catalog schema contains seven tables organized around artists, albums, tracks, genres, media types, and playlists.



The `track` table is the central entity for catalog-level analysis, connecting to albums, genres, and media types. The `playlist\_track` table provides the bridge between playlists and tracks through a composite primary key.



Understanding these relationships will help build accurate SQL queries for aggregation, joins, subqueries, CTEs, and window functions in later stages of the Music Store Sales Analysis project.



