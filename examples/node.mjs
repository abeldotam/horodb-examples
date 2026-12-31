// HoroDB API — Node 18+ (global fetch).  HORODB_API_KEY=xxx node examples/node.mjs
const BASE = 'https://horodb.net/v1';
const key = process.env.HORODB_API_KEY;
if (!key) throw new Error('set HORODB_API_KEY');

async function api(path) {
  const res = await fetch(`${BASE}${path}`, {
    headers: { 'X-API-Key': key, Accept: 'application/json' },
  });
  if (!res.ok) throw new Error(`${path} -> ${res.status} ${await res.text()}`);
  return res.json();
}

const brands = await api('/brands?limit=5');
console.log('brands:', brands);

const rolex = await api('/brands/rolex');
console.log('rolex:', JSON.stringify(rolex).slice(0, 300));

const facets = await api('/models/facets');
console.log('facets keys:', Object.keys(facets));
