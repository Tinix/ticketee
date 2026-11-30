# Ticketee

Ticketee is a small project-management and issue-tracking application built with
Ruby on Rails. Users sign up, browse projects and file tickets against them;
tickets can carry tags, file attachments, a workflow state and a comment thread,
and users who watch a ticket get an email whenever someone comments on it.
Administrators manage projects, users and the list of ticket states.

## Features

- **Accounts** with [Devise](https://github.com/heartcombo/devise): sign up, sign in, sign out.
  Archived users can no longer sign in.
- **Projects** listed on the home page. Only admins can create, edit or delete them.
- **Tickets** inside a project, with name, description, author and creation time.
  - Comma-separated **tags** (`browser, visual testing`).
  - Multiple **attachments** uploaded with drag & drop (Dropzone + Active Storage).
  - A **state** (New, Open, Closed…). New tickets get the default state.
- **Comments** on tickets. A comment can move the ticket to another state, and the
  thread shows every state change.
- **Watchers and email notifications**: ticket authors and commenters watch a ticket
  automatically; every new comment emails the other watchers. Users can watch or
  unwatch a ticket at any time.
- **Admin area** (`/admin`): manage users (create, edit, grant admin, archive), manage
  projects, create states and choose the default one.

## Tech stack

| Component | Version |
|-----------|---------|
| Ruby      | 2.7.4   |
| Rails     | 6.1.7   |
| Database  | SQLite 3 |
| Front end | Webpacker 5, Bootstrap 5, Turbolinks, Dropzone |
| Node.js   | 16.x (Webpack 4 does not build on newer Node versions without extra flags) |
| Yarn      | 1.22.x  |
| Tests     | RSpec, Capybara, FactoryBot, email_spec, Selenium (headless Chrome) |

## Setup

The exact Ruby and Node versions are pinned in `.tool-versions` (asdf) and
`.ruby-version`.

```bash
asdf install            # Ruby 2.7.4 and Node.js 16.20.2
corepack enable         # provides the yarn command
bundle install
yarn install --frozen-lockfile
bin/rails db:setup      # creates the database, loads the schema and the seeds
```

> **Ruby 2.7 is end-of-life** and may not compile with the toolchains of recent
> distributions (for example GCC 14 on Debian 13). If `asdf install` fails, the
> official `ruby:2.7.4` Docker image works:
>
> ```bash
> docker run --rm -it -v "$PWD":/app -w /app ruby:2.7.4 bash
> ```
>
> Node.js 16 and Yarn still have to be available inside the container to build the assets.

The seeds create these accounts, the sample projects and four ticket states:

| Email                 | Password   | Role  |
|-----------------------|------------|-------|
| `admin@ticketee.com`  | `password` | Admin |
| `viewer@ticketee.com` | `password` | User  |

## Running the app

```bash
bin/rails server           # http://localhost:3000
bin/webpack-dev-server     # optional: live-reloads JavaScript and CSS
```

`Procfile.dev` starts both processes with a tool such as `foreman start -f Procfile.dev`.
Emails sent in development can be previewed at
<http://localhost:3000/rails/mailers/comment_mailer/new_comment>.

## Routes

| Path | What it does |
|------|--------------|
| `/` | List of projects |
| `/projects/:id` | Project page with its tickets |
| `/projects/:project_id/tickets/new` | New ticket (signed-in users) |
| `/projects/:project_id/tickets/:id` | Ticket, attributes, comments and watchers |
| `PATCH /projects/:project_id/tickets/:id/watch` | Watch or unwatch a ticket |
| `POST /tickets/:ticket_id/comments` | Add a comment (and optionally change the state) |
| `/users/sign_up`, `/users/sign_in` | Devise registration and sign-in |
| `/admin` | Admin lounge |
| `/admin/projects/new`, `/admin/projects/:id/edit` | Create and edit projects |
| `/admin/users` | Manage users, `PATCH /admin/users/:id/archive` archives one |
| `/admin/states` | List states, create them, `PATCH /admin/states/:id/make_default` |

Run `bin/rails routes` for the complete list.

## Running the tests

```bash
bin/rails db:test:prepare
bundle exec rspec
```

The suite has model, mailer, request and feature specs. Specs tagged `js: true`
(the attachment uploads) drive a headless Chrome through Selenium, so they need
Google Chrome or Chromium installed; the `webdrivers` gem downloads the matching
ChromeDriver on the first run. To skip them:

```bash
bundle exec rspec --tag ~js
```

## License

Licensed under the Apache License 2.0. See [LICENSE.md](LICENSE.md).
