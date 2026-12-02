# Changelog

## v0.3.0

### Changed

- Require Elixir 1.17 and Erlang/OTP 27 or later, and use HTTPoison 3, ISBN 0.2, and ExDoc 0.40.

### Fixed

- Normalize hyphens and lowercase check digits when looking up a single ISBN.
- Return `:invalid_isbn` for malformed ISBNs and invalid checksums.
