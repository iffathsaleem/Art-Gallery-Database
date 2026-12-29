# Art gallery database

This relational database tracks artists, paintings, exhibitions, permanent holdings and loans. The original coursework design is available as an [editable ER diagram](Gallery.drawio). The SQL files provide a runnable SQLite adaptation.

## Run the database

With SQLite installed, run the following commands from the repository root in a new database.

```text
sqlite3 gallery.db
.read schema.sql
.read sample_data.sql
.headers on
.mode column
.read queries.sql
PRAGMA foreign_key_check;
.quit
```

The foreign-key check should return no rows. The sample data is a coursework dataset for practising queries. Loan details, purchase costs and exhibition links are illustrative.

## Tables and relationships

| Table | Records | Role |
| --- | ---: | --- |
| `artist` | 10 | Artist names, dates, birthplace, period and style |
| `painting` | 50 | Works linked to their artists |
| `exhibition` | 10 | Exhibition names and dates |
| `permanent_painting` | 10 | Purchases and display status |
| `loaned_painting` | 10 | Lenders, borrowers and loan dates |
| `painting_exhibition` | 50 | Many-to-many links between works and exhibitions |

The [schema](schema.sql) uses text identifiers to preserve leading zeroes. The [sample data](sample_data.sql) retains the structured fields from the coursework, with standardised dates and artist keys. Long biographies and painting descriptions were omitted.

## Example queries

The [ten queries](queries.sql) explore artistic styles, materials, birthplaces, exhibition dates and loan history. In the supplied data, five paintings match Cubism, three permanent works are in storage and seven loans were returned by the end of 2022.

The final query uses a left join to include all 50 paintings, including those with no recorded loan.

Completed for Database Design and Implementation, 2023–24.
