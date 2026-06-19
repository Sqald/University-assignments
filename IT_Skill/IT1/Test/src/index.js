// src/index.js
const http = require('http');

http.createServer((req, res) => {
  if (req.method === 'GET' && req.url === '/') {
    res.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('Welcome to Node!');
  } else {
    res.writeHead(404);
    res.end();
  }
}).listen(3000);