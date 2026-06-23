'use strict';

const Fastify = require('fastify');
const fastify = Fastify({
  logger: {
    level: 'info',
    transport: { target: 'pino-pretty', options: { colorize: false } }
  }
});

// ---------------------------------------------------------------------------
// Données en mémoire (catalogue d'une médiathèque)
// ---------------------------------------------------------------------------
let nextId = 6;
const books = [
  { id: 1, title: 'Le Petit Prince',        author: 'Antoine de Saint-Exupéry', year: 1943, available: true  },
  { id: 2, title: "L'Étranger",             author: 'Albert Camus',             year: 1942, available: true  },
  { id: 3, title: 'Notre-Dame de Paris',    author: 'Victor Hugo',              year: 1831, available: false },
  { id: 4, title: 'Madame Bovary',          author: 'Gustave Flaubert',         year: 1857, available: true  },
  { id: 5, title: 'Les Misérables',         author: 'Victor Hugo',              year: 1862, available: true  }
];

// ---------------------------------------------------------------------------
// Routes
// ---------------------------------------------------------------------------

// Healthcheck (utilisé par Gravitee pour le health-check de l'endpoint)
fastify.get('/health', async () => ({
  status: 'UP',
  service: 'library-api',
  timestamp: new Date().toISOString()
}));

// Métadonnées du service
fastify.get('/', async () => ({
  service: 'library-api',
  version: '1.0.0',
  description: 'API de démonstration - catalogue de livres',
  endpoints: [
    'GET    /health',
    'GET    /books          (query: author, available)',
    'GET    /books/:id',
    'POST   /books          (body: title, author, year)',
    'PUT    /books/:id      (body: any field)',
    'DELETE /books/:id',
    'GET    /authors',
    'GET    /slow           (réponse lente, utile pour démos timeout)',
    'GET    /error/:code    (force un code HTTP)'
  ]
}));

// Lister / filtrer les livres
fastify.get('/books', async (request) => {
  const { author, available } = request.query;
  let result = [...books];
  if (author) {
    result = result.filter(b => b.author.toLowerCase().includes(author.toLowerCase()));
  }
  if (available !== undefined) {
    result = result.filter(b => b.available === (available === 'true'));
  }
  return { count: result.length, items: result };
});

// Récupérer un livre
fastify.get('/books/:id', async (request, reply) => {
  const book = books.find(b => b.id === parseInt(request.params.id, 10));
  if (!book) return reply.code(404).send({ error: 'Book not found', id: request.params.id });
  return book;
});

// Créer un livre
fastify.post('/books', async (request, reply) => {
  const { title, author, year } = request.body || {};
  if (!title || !author) {
    return reply.code(400).send({ error: 'Fields "title" and "author" are required' });
  }
  const book = { id: nextId++, title, author, year: year || null, available: true };
  books.push(book);
  reply.code(201);
  return book;
});

// Mettre à jour un livre
fastify.put('/books/:id', async (request, reply) => {
  const book = books.find(b => b.id === parseInt(request.params.id, 10));
  if (!book) return reply.code(404).send({ error: 'Book not found' });
  const { title, author, year, available } = request.body || {};
  if (title !== undefined)     book.title     = title;
  if (author !== undefined)    book.author    = author;
  if (year !== undefined)      book.year      = year;
  if (available !== undefined) book.available = available;
  return book;
});

// Supprimer un livre
fastify.delete('/books/:id', async (request, reply) => {
  const idx = books.findIndex(b => b.id === parseInt(request.params.id, 10));
  if (idx === -1) return reply.code(404).send({ error: 'Book not found' });
  const [deleted] = books.splice(idx, 1);
  return { deleted: true, book: deleted };
});

// Lister les auteurs distincts
fastify.get('/authors', async () => {
  const authors = [...new Set(books.map(b => b.author))].sort();
  return { count: authors.length, items: authors };
});

// Endpoint volontairement lent (pour démos de timeout / rate-limit)
fastify.get('/slow', async () => {
  await new Promise(r => setTimeout(r, 3000));
  return { message: 'Réponse après 3s', timestamp: new Date().toISOString() };
});

// Endpoint qui force un code HTTP (utile pour tester transform-headers / fault-tolerance)
fastify.get('/error/:code', async (request, reply) => {
  const code = parseInt(request.params.code, 10) || 500;
  return reply.code(code).send({ error: `Forced HTTP ${code}`, code });
});

// ---------------------------------------------------------------------------
// Démarrage
// ---------------------------------------------------------------------------
const start = async () => {
  try {
    await fastify.listen({ port: 3000, host: '0.0.0.0' });
    fastify.log.info('library-api ready on :3000');
  } catch (err) {
    fastify.log.error(err);
    process.exit(1);
  }
};
start();
