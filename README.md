# README

## About the Project

## Prerequisites
Make sure you have the following dependencies installed:
- Ruby version 3.4.2
- PostgreSQL

## Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/icarodavi/ingressou.git
   ```
2. Navigate to the project directory:
   ```bash
   cd ingressou
   ```
3. Install the dependencies:
   ```bash
   bundle install
   ```

## How to Run
1. Set up the database:
   - Ensure PostgreSQL is running.
   - Create and migrate the database:
     ```bash
     rails db:create db:migrate
     ```
2. Start the server:
   ```bash
   rails server
   ```
   or

   ```bash
   bin/dev
   ```

3. Access the application at `http://localhost:3000`.

## Tests
To run the test suite:
```bash
rails test
```
