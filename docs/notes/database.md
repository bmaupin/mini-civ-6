# Database

## Deleting items from the database

#### Safe to delete

- Projects
  - Projects are safe to delete except for Spaceport projects (`PROJECT_LAUNCH*`) which are referenced by various Lua scripts since it's related to a victory condition

#### Not safe to delete

- Districts
  - They can be disabled and hidden from civic/tech trees
