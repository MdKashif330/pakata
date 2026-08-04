# Pakata

Modern rebuild of **pakata-old** (`feature/martfury` branch) on:

- **Ruby 3.4.3**
- **Rails 8.1**
- **PostgreSQL**
- Martfury storefront theme
- Devise + Rolify, FriendlyId, Ancestry, Globalize, Kaminari, Simple Form, Geocoder, Money, pg_search, kt-paperclip

## Setup

```bash
cd ~/Projects/pakata
rvm use 3.4.3
cp .env.example .env   # edit DB / branding if needed
bundle install
rails db:prepare
rails db:seed
rails s -b 127.0.0.1 -p 3000
```

## Default admin

- Email: `admin@democommerce.com`
- Password: `12345678`

## Notes

- Source of truth for UI/features: `pakata-old` branch `feature/martfury`
- Theme CSS/JS: `public/legacy/stylesheets/martfury_theme.bundle.css` and `public/legacy/javascripts/martfury.bundle.js`
- Theme images: `app/assets/images/theme/` (+ `public/assets/theme/`)
- Branding ENV: `PROJECT_NAME`, `PROJECT_EMAIL`, phones, `LOGO_LOCATION`
