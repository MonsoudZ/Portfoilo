# Portfolio Application

A modern portfolio website built with Ruby on Rails 8, featuring Turbo for dynamic interactions, Tailwind CSS for styling, and esbuild for JavaScript bundling.

## Features

- **Coding Projects Showcase**: Display your coding projects with descriptions, technologies, GitHub links, and live demos
- **Client Websites Gallery**: Showcase custom websites built for clients
- **Modern Tech Stack**: Built with the latest Rails 8, Turbo, Tailwind CSS v4, and esbuild
- **Responsive Design**: Beautiful, mobile-friendly interface using Tailwind CSS
- **Fast & Interactive**: Turbo provides SPA-like navigation without page reloads

## Technology Stack

- **Ruby**: 3.3.6
- **Rails**: 8.1.1
- **Turbo Rails**: 2.0.20 (Hotwire)
- **Stimulus**: 3.2.2
- **Tailwind CSS**: 4.1.16
- **esbuild**: 0.25.12
- **Database**: SQLite3

## Getting Started

### Prerequisites

- Ruby 3.3.6
- Node.js and Yarn

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Portfoilo
```

2. Install dependencies:
```bash
bundle install
yarn install
```

3. Setup the database:
```bash
bin/rails db:create db:migrate
```

4. Start the development server:
```bash
bin/dev
```

The application will be available at `http://localhost:3000`

## Usage

### Adding Projects

Navigate to `/projects/new` to add a new coding project. Include:
- Title
- Description
- Technologies used
- GitHub URL
- Live demo URL
- Image URL
- Featured status (to show on homepage)

### Adding Client Websites

Navigate to `/client_websites/new` to add a new client website. Include:
- Client name
- Project name
- Description
- Technologies used
- Live URL
- Image URL
- Featured status (to show on homepage)
- Completion date

## Development

### Running Tests

```bash
bin/rails test
```

### Code Quality

The project includes:
- Rubocop for Ruby style enforcement
- Brakeman for security scanning
- Bundler Audit for dependency security checks

### Asset Building

The app uses:
- **esbuild** for JavaScript bundling
- **Tailwind CSS** for CSS processing

Assets are automatically built when running `bin/dev`.

## Deployment

This application is configured with Kamal for easy Docker-based deployment. See `config/deploy.yml` for deployment configuration.

## License

This project is available for personal and commercial use.
