# Food Delivery Backend

This directory contains a lightweight Node.js backend that exposes a REST API for the Food Delivery application. It uses Express for routing, Nodemon for development reloading, and keeps a simple in-memory data store with example restaurants, menus, and orders.

## Getting started

1. Install dependencies:

   ```bash
   npm install
   ```

2. Start the development server with automatic reloads:

   ```bash
   npm run dev
   ```

   This command runs the API with Nodemon on [http://localhost:5000](http://localhost:5000) by default.

3. To run without Nodemon (e.g., in production):

   ```bash
   npm start
   ```

## Configuration

Environment variables are loaded from a `.env` file if present. You can specify a custom port by setting `PORT`. For example:

```env
PORT=8080
```

## Available endpoints

- `GET /` – Health check and list of primary endpoints.
- `GET /api/restaurants` – List restaurants with summary details.
- `GET /api/restaurants/:id` – Retrieve full details for a single restaurant.
- `GET /api/restaurants/:id/menu` – Retrieve the menu for a restaurant.
- `POST /api/orders` – Place a new order.
- `GET /api/orders` – Retrieve orders placed during the current server session.

The API uses an in-memory data store for demonstration purposes. For production use you should replace it with a persistent database.
