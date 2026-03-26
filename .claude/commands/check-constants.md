Check that no business values are hardcoded outside of constants.ts:

1. Search for hardcoded prices (R[0-9], \$[0-9], [0-9]+\.00)
2. Search for hardcoded email addresses (@gmail, @outlook, @yahoo — excluding test files)
3. Search for hardcoded phone numbers
4. Search for hardcoded URLs (https:// — excluding imports, comments, and config files)
5. Search for hardcoded percentage values used in business logic (commission, VAT, etc.)

For each finding:
- Show the file and line
- Show what should come from constants.ts instead
- Fix it by importing from constants.ts

Skip: test files, config files (next.config, tsconfig, etc.), CLAUDE.md, node_modules
