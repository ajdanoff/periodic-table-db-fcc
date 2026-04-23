# Periodic Table Database

A Bash and PostgreSQL project for querying information about chemical elements.

## Description

This project is part of the freeCodeCamp Relational Database curriculum.  
It lets a user query the periodic table database by atomic number, symbol, or element name, and prints information about the matching element.

## Files

- `element.sh` — main Bash script.
- `periodic_table.sql` — PostgreSQL database dump.
- `tests.sh` — local smoke test script for the main functionality.

## Requirements

- Bash
- PostgreSQL

## How to run

1. Clone the repository.
2. Make sure PostgreSQL is installed and running.
3. Restore the database from the SQL dump if needed.
4. Make the script executable if necessary:

```bash
chmod +x element.sh
chmod +x tests.sh
```

5. Run the script with an argument:

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```

## Example output

```text
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.
```

## Tests

You can run the local test script with:

```bash
bash tests.sh
```

This script checks:
- elements by atomic number,
- a non-existent atomic number,
- basic success and failure cases.

## Notes

- If no argument is provided, the script prints a message asking for one.
- If the argument does not match any element in the database, the script prints an error message.
- The repository includes the database dump required to recreate the project state.

## License

This project is part of freeCodeCamp educational work.