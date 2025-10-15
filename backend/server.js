import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

// In-memory data store
const restaurants = [
  {
    id: 'taco-express',
    name: 'Taco Express',
    description: 'Fresh street tacos, burritos, and quesadillas made to order.',
    cuisine: 'Mexican',
    rating: 4.7,
    deliveryFee: 2.99,
    estimatedDeliveryTime: '25-35 min',
    menu: [
      {
        id: 'al-pastor-taco',
        name: 'Al Pastor Taco',
        price: 3.25,
        description: 'Marinated pork, grilled pineapple, onion, and cilantro on a corn tortilla.'
      },
      {
        id: 'carne-asada-burrito',
        name: 'Carne Asada Burrito',
        price: 10.5,
        description: 'Grilled steak with beans, rice, pico de gallo, and guacamole.'
      },
      {
        id: 'veggie-quesadilla',
        name: 'Veggie Quesadilla',
        price: 8.75,
        description: 'Grilled peppers, onions, mushrooms, and cheese in a flour tortilla.'
      }
    ]
  },
  {
    id: 'sushi-garden',
    name: 'Sushi Garden',
    description: 'Hand-crafted sushi rolls and Japanese favorites with a modern twist.',
    cuisine: 'Japanese',
    rating: 4.8,
    deliveryFee: 4.5,
    estimatedDeliveryTime: '35-45 min',
    menu: [
      {
        id: 'dragon-roll',
        name: 'Dragon Roll',
        price: 13.25,
        description: 'Shrimp tempura, cucumber, avocado, and eel sauce.'
      },
      {
        id: 'salmon-nigiri-set',
        name: 'Salmon Nigiri Set',
        price: 12,
        description: 'Six pieces of fresh salmon nigiri served with pickled ginger and wasabi.'
      },
      {
        id: 'miso-ramen',
        name: 'Miso Ramen',
        price: 14.5,
        description: 'Rich miso broth with noodles, pork chashu, and soft boiled egg.'
      }
    ]
  },
  {
    id: 'green-bowl',
    name: 'Green Bowl',
    description: 'Healthy and hearty bowls packed with vegetables, grains, and proteins.',
    cuisine: 'Fusion',
    rating: 4.5,
    deliveryFee: 1.99,
    estimatedDeliveryTime: '20-30 min',
    menu: [
      {
        id: 'mediterranean-bowl',
        name: 'Mediterranean Bowl',
        price: 11,
        description: 'Falafel, hummus, tabbouleh, cucumber, tomato, and tahini dressing.'
      },
      {
        id: 'teriyaki-tofu-bowl',
        name: 'Teriyaki Tofu Bowl',
        price: 10,
        description: 'Marinated tofu with brown rice, broccoli, carrots, and teriyaki glaze.'
      },
      {
        id: 'southwest-chicken-bowl',
        name: 'Southwest Chicken Bowl',
        price: 12.5,
        description: 'Grilled chicken, black beans, corn, salsa, and chipotle crema over quinoa.'
      }
    ]
  }
];

const orders = [];

app.get('/', (_req, res) => {
  res.json({
    status: 'ok',
    message: 'Food Delivery API is running',
    endpoints: {
      restaurants: '/api/restaurants',
      order: '/api/orders'
    }
  });
});

app.get('/api/restaurants', (_req, res) => {
  res.json(restaurants.map(({ menu, ...rest }) => ({
    ...rest,
    menuItems: menu.length
  })));
});

app.get('/api/restaurants/:id', (req, res) => {
  const restaurant = restaurants.find(r => r.id === req.params.id);
  if (!restaurant) {
    return res.status(404).json({ error: 'Restaurant not found' });
  }
  res.json(restaurant);
});

app.get('/api/restaurants/:id/menu', (req, res) => {
  const restaurant = restaurants.find(r => r.id === req.params.id);
  if (!restaurant) {
    return res.status(404).json({ error: 'Restaurant not found' });
  }
  res.json(restaurant.menu);
});

app.post('/api/orders', (req, res) => {
  const { customerName, restaurantId, items } = req.body;

  if (!customerName || !restaurantId || !Array.isArray(items) || items.length === 0) {
    return res.status(400).json({ error: 'customerName, restaurantId, and items are required.' });
  }

  const restaurant = restaurants.find(r => r.id === restaurantId);
  if (!restaurant) {
    return res.status(404).json({ error: 'Restaurant not found.' });
  }

  const orderTotal = items.reduce((total, itemId) => {
    const menuItem = restaurant.menu.find(item => item.id === itemId);
    if (!menuItem) {
      throw new Error(`Menu item ${itemId} does not exist for ${restaurant.name}.`);
    }
    return total + menuItem.price;
  }, 0);

  const newOrder = {
    id: `order-${orders.length + 1}`,
    customerName,
    restaurantId,
    items,
    total: Number(orderTotal.toFixed(2)),
    placedAt: new Date().toISOString()
  };

  orders.push(newOrder);

  res.status(201).json({
    message: 'Order placed successfully.',
    order: newOrder
  });
});

app.get('/api/orders', (_req, res) => {
  res.json(orders);
});

app.use((err, _req, res, _next) => {
  console.error(err);
  res.status(500).json({ error: 'An unexpected error occurred.' });
});

app.listen(PORT, () => {
  console.log(`Food Delivery API server running on port ${PORT}`);
});
