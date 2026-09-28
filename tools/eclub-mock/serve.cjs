const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = process.env.PORT || 8081;
const ROOT = __dirname;

const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.css': 'text/css' };

http.createServer((req, res) => {
	const url = new URL(req.url, 'http://x');
	const file = url.pathname === '/' ? 'index.html' : url.pathname.slice(1);
	const full = path.join(ROOT, path.normalize(file));

	if (!full.startsWith(ROOT) || !fs.existsSync(full) || fs.statSync(full).isDirectory()) {
		res.writeHead(404).end('not found');
		return;
	}

	res.writeHead(200, { 'Content-Type': TYPES[path.extname(full)] || 'application/octet-stream' });
	fs.createReadStream(full).pipe(res);
}).listen(PORT, () => console.log(`eclub-mock em http://localhost:${PORT}`));
