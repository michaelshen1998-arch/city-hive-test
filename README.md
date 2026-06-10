# README

## Setting up the Application

### 1. Clone the repository

```bash
git clone https://github.com/michaelshen1998-arch/city-hive-test.git
cd city-hive-test
```

### 2. Build the Docker images

```bash
docker compose build
```

### 3. Starting the Application

Start all services:

```bash
docker compose up -d
```

### 4. Seed the database

```bash
docker compose run --rm app bin/rails db:seed
```

---

The application is available at:

```text
http://localhost:3000
```

---

## Running Unit and Integration Tests

Minitest:

```bash
docker compose run --rm app bin/rails test
```

---

## Setting up Verification Script

```bash
npm install
```

---

## Running Verification Script

```bash
npm run verify
```

---