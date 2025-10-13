# Todolist
A simple todo list app for OCaml learning purposes.

## Housekeeping
- [ ] Consistent format for all modules and interfaces
-- [ ] All interfaces and modules to follow: - type : debug/test functions :
serialization functions : api functions

## MVP
- [ ] Finalize the `item` record structure
- [ ] Generate local keys for the filtered displayed list, so the user can
select items by number
- [ ] Allow the user to create and edit items - read from stdin

## Features
- [ ] TUI allowing the user to "select" items from the list
- [ ] Separate the back end storage from the front-facing API (i.e. CRUD
operations should be agnostic to what is used for the persistent back end)

## Done
- [x] Implement persistent file or database storage
- [x] Implement reading and writing from the persistent storage
