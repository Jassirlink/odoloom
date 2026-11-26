# Architecture

The app is organized by feature. Shared domain models and the `GarageRepository` interface define the boundary between presentation and persistence. Feature screens render those domain types and call the repository. Drift-generated row classes are internal to the database layer. SQLite owns durable records, linked financial entries and report aggregations.

## Startup and routing

`OdoLoomBootstrap` opens preferences, initializes SQLite, opens attachment storage and initializes reminders. It retries startup errors from the splash screen. GetIt registers the repository and device services in the composition root. GoRouter places the five tabs in an indexed stateful shell. Vehicle records, settings tools and report pages use routes outside the shell. Preferences and device authentication gate access at startup and when the app returns to the foreground.

The active-vehicle Cubit tracks the database stream and the preferred vehicle ID. Views read paged or reactive queries with a narrow vehicle, record type or date scope. Filters and form state live with the corresponding view. Retain domain validation in the repository so background and UI clients use the same rules.

## Package roles

| Dependency group | Role |
| --- | --- |
| `flutter_bloc`, `equatable` | Reactive active-vehicle selection |
| `drift`, `drift_flutter`, `sqlite3` | Relational persistence, background executor and SQLite test databases |
| `build_runner`, `drift_dev` | Database code generation |
| `get_it`, `go_router` | Dependency injection and nested navigation |
| `shared_preferences`, `local_auth` | Device preferences and optional device authentication |
| `flutter_local_notifications`, `flutter_timezone`, `timezone` | Permission-aware local notification scheduling |
| `path_provider`, `path`, `uuid` | Application directories, relative file locations and record IDs |
| `image_picker`, `flutter_image_compress`, `file_picker`, `open_filex` | Scoped import, compression, file save and platform document viewing |
| `fl_chart`, `intl`, `flutter_localizations` | Charts, formatting and translations |
| `cupertino_icons` | Font asset for Flutter and plugin controls that use Cupertino glyphs |
| `pdf`, `printing`, `share_plus` | Local report rendering, print preview and system sharing |
| `crypto`, `cryptography` | Backup integrity, password derivation and authenticated encryption |

The app lock delegates verification to the platform. It has no app password or long-lived application secret to place in secure storage.

## Backup and restore

The version 1 length-delimited `.odoloom` container stores format and schema metadata, a consistent database snapshot, safe preferences and optional file bytes. SHA-256 detects corruption in unencrypted containers. Password-protected containers use AES-256-GCM with a random nonce and a PBKDF2-HMAC-SHA256 key derived with 600,000 iterations and a random salt. The format binds attachments by generated relative filename and imposes 64 MiB total and 16 MiB per-file limits.

Restore validates metadata and safe attachment references, stages attachments, shows the restore preview and replaces validated records in a transaction. Attachments are rebased to new references before replacement. The scheduler reconciles local reminders afterward. Back up the current garage before replacing it if you may need existing records. Upgrades must explicitly migrate both the schema and any older supported backup shapes.
