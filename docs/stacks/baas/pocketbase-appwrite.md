# PocketBase and Appwrite

Open-source, self-hostable alternatives when you want BaaS features without a
cloud provider's limits.

## PocketBase

- A **single Go binary** with SQLite, auth, file storage, realtime and an admin UI.
- Best for: internal tools, small apps, prototypes, apps with one server.
- Not for: horizontal scaling (single SQLite file on one machine).
- Hosting: free on an **Oracle Cloud Always Free** VM, or any small VPS. Back up
  the `pb_data` folder (e.g. Litestream or scheduled copies to Cloudflare R2).
  Managed PocketBase hosting (PocketHost) is paid.
- Extend with Go or JavaScript hooks.

```powershell
# download from pocketbase.io, then
./pocketbase serve      # admin UI at http://127.0.0.1:8090/_/
```

## Appwrite

- Fuller platform: databases, auth, storage, functions (many languages), messaging, sites hosting.
- Self-host with Docker Compose, or use **Appwrite Cloud** (free plan).
- Appwrite Cloud free projects **pause after about a week without activity**
  and can be deleted if left paused; fine for practice, check before launch.

## Choosing among BaaS options

| | Supabase | Firebase | PocketBase | Appwrite |
|---|---|---|---|---|
| Data model | Postgres (SQL) | Documents (NoSQL) | SQLite (SQL-ish collections) | Documents |
| Self-host | yes (complex) | no | yes (trivial) | yes (Docker) |
| Free cloud | yes (pauses when idle) | yes (Spark is limited) | no official | yes (pauses when idle) |
| Push notifications | via third party | built in (FCM) | via third party | built in |
| Best for | most web and mobile apps | mobile apps in Google's ecosystem | small self-hosted apps | self-hosted full platform |
