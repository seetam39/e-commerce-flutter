const mongoose = require('mongoose');
const dotenv = require('dotenv');
const Product = require('./models/Product');

dotenv.config();

// Sample products with images, prices, and descriptions
const sampleProducts = [
  {
    name: 'iPhone 15 Pro Max',
    description: 'The latest iPhone with advanced camera system, A17 Pro chip, and titanium design. Features a 6.7-inch Super Retina XDR display.',
    price: 1199.99,
    category: 'electronics',
    image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=500',
    stock: 50,
    ratings: 4.8,
    numReviews: 125
  },
  {
    name: 'MacBook Pro 16"',
    description: 'Supercharged by M3 Pro or M3 Max chip. Up to 22 hours of battery life. Liquid Retina XDR display.',
    price: 2499.99,
    category: 'electronics',
    image: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500',
    stock: 30,
    ratings: 4.9,
    numReviews: 89
  },
  {
    name: 'Sony WH-1000XM5',
    description: 'Industry-leading noise cancellation with Auto NC Optimizer. Exceptional sound quality and 30-hour battery life.',
    price: 399.99,
    category: 'electronics',
    image: 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500',
    stock: 100,
    ratings: 4.7,
    numReviews: 234
  },
  {
    name: 'Nike Air Max 270',
    description: 'Max Air unit provides lightweight cushioning. Modern design with visible Air unit in the heel.',
    price: 149.99,
    category: 'clothing',
    image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    stock: 200,
    ratings: 4.5,
    numReviews: 456
  },
  {
    name: 'Adidas Ultraboost 22',
    description: 'Responsive BOOST midsole and Primeknit upper for ultimate comfort. Continental rubber outsole.',
    price: 179.99,
    category: 'clothing',
    image: 'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=500',
    stock: 150,
    ratings: 4.6,
    numReviews: 312
  },
  {
    name: 'Levi\'s 501 Original Fit',
    description: 'Classic straight leg jeans with a button fly. 100% cotton denim for lasting quality.',
    price: 69.99,
    category: 'clothing',
    image: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=500',
    stock: 300,
    ratings: 4.4,
    numReviews: 567
  },
  {
    name: 'The Great Gatsby',
    description: 'F. Scott Fitzgerald\'s classic novel about the American Dream. A timeless literary masterpiece.',
    price: 14.99,
    category: 'books',
    image: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    stock: 500,
    ratings: 4.7,
    numReviews: 890
  },
  {
    name: 'Atomic Habits',
    description: 'James Clear\'s revolutionary system for building good habits and breaking bad ones.',
    price: 24.99,
    category: 'books',
    image: 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=500',
    stock: 400,
    ratings: 4.8,
    numReviews: 1023
  },
  {
    name: 'Harry Potter Complete Set',
    description: 'All 7 books in the Harry Potter series by J.K. Rowling. A magical adventure for all ages.',
    price: 89.99,
    category: 'books',
    image: 'https://images.unsplash.com/photo-1618666012174-83b441c0bc76?w=500',
    stock: 150,
    ratings: 4.9,
    numReviews: 1567
  },
  {
    name: 'Dyson V15 Detect',
    description: 'Laser reveals invisible dust. Piezo sensor counts particles. LCD screen shows proof of clean.',
    price: 749.99,
    category: 'home',
    image: 'https://images.unsplash.com/photo-1558317374-067fb5f30001?w=500',
    stock: 75,
    ratings: 4.6,
    numReviews: 234
  },
  {
    name: 'Instant Pot Duo 7-in-1',
    description: 'Electric pressure cooker, slow cooker, rice cooker, and more. 6 quart capacity.',
    price: 89.99,
    category: 'home',
    image: 'https://images.unsplash.com/photo-1585515320310-259814833e62?w=500',
    stock: 120,
    ratings: 4.7,
    numReviews: 567
  },
  {
    name: 'Ninja Professional Blender',
    description: '1000-watt motor with Total Crushing blades. 72 oz total capacity pitcher.',
    price: 129.99,
    category: 'home',
    image: 'https://images.unsplash.com/photo-1570222094114-d054a817e56b?w=500',
    stock: 90,
    ratings: 4.5,
    numReviews: 345
  },
  {
    name: 'Wilson Evolution Basketball',
    description: 'Official size and weight. Indoor leather-like cover for superior grip and feel.',
    price: 49.99,
    category: 'sports',
    image: 'https://images.unsplash.com/photo-1519861531473-92002639313cc?w=500',
    stock: 200,
    ratings: 4.6,
    numReviews: 234
  },
  {
    name: 'Titleist Pro V1 Golf Balls',
    description: 'The #1 ball in golf. Exceptional distance and short game spin control. 12 pack.',
    price: 47.99,
    category: 'sports',
    image: 'https://images.unsplash.com/photo-1535131749006-b7f58c99034b?w=500',
    stock: 500,
    ratings: 4.9,
    numReviews: 789
  },
  {
    name: 'Nike Pro Leggings',
    description: 'Compression fit for muscle support. Dri-FIT technology wicks sweat. High waist design.',
    price: 65.99,
    category: 'sports',
    image: 'https://images.unsplash.com/photo-1506619216599-9d16dc0909dd?w=500',
    stock: 250,
    ratings: 4.5,
    numReviews: 456
  },
  {
    name: 'LEGO Star Wars Millennium Falcon',
    description: 'Build the iconic spaceship with 7541 pieces. Features detailed interior and exterior.',
    price: 849.99,
    category: 'toys',
    image: 'https://images.unsplash.com/photo-4780291-39c9404d746b?w=500',
    stock: 40,
    ratings: 4.9,
    numReviews: 567
  },
  {
    name: 'Barbie Dreamhouse',
    description: 'Multi-story dollhouse with 70+ pieces of furniture. Elevator and pool included.',
    price: 199.99,
    category: 'toys',
    image: 'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=500',
    stock: 60,
    ratings: 4.7,
    numReviews: 345
  },
  {
    name: 'Nintendo Switch OLED',
    description: 'Vivid 7-inch OLED screen. Wide adjustable stand. Enhanced audio. 64 GB internal storage.',
    price: 349.99,
    category: 'toys',
    image: 'https://images.unsplash.com/photo-1612287230202-1ff1d85d1bdf?w=500',
    stock: 80,
    ratings: 4.8,
    numReviews: 890
  }
];

async function seedProducts() {
  try {
    // Connect to MongoDB
    await mongoose.connect(process.env.MONGODB_URI);
    console.log('Connected to MongoDB');

    // Clear existing products
    await Product.deleteMany({});
    console.log('Cleared existing products');

    // Insert sample products
    await Product.insertMany(sampleProducts);
    console.log(`Added ${sampleProducts.length} sample products`);

    console.log('Seed completed successfully!');
    process.exit(0);
  } catch (error) {
    console.error('Error seeding products:', error.message);
    process.exit(1);
  }
}

seedProducts();
