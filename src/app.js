require('dotenv').config();
const express = require('express');
const helmet = require('helmet');
const morgan = require('morgan');
const mongoose = require('mongoose');

const app = express();
app.use(helmet());
app.use(express.json());
app.use(morgan('tiny'));

const MONGO_URI = process.env.MONGO_URI || 'mongodb://localhost:27017/secure-demo';

mongoose.connect(MONGO_URI, { useNewUrlParser: true, useUnifiedTopology: true })
  .then(() => console.log('Connected to MongoDB'))
  .catch(err => console.error('MongoDB connection error:', err.message));

const Note = mongoose.model('Note', new mongoose.Schema({
  title: { type: String, required: true },
  body: String,
  createdAt: { type: Date, default: Date.now }
}));

app.get('/health', (req, res) => res.json({ status: 'ok' }));

app.get('/notes', async (req, res) => {
  const notes = await Note.find().limit(50).lean();
  res.json(notes);
});

app.post('/notes', async (req, res) => {
  const n = new Note(req.body);
  await n.save();
  res.status(201).json(n);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server listening on ${PORT}`));

module.exports = app;
