const cart = [
  { name: 'Keyboard', price: '49.99' },
  { name: 'Mouse', price: '19.50' },
  { name: 'Cable', price: '5.25' }
];

function totalCost (items) {
  let total = 0;
  for (const item of items) {
    total += Number(item.price);
  }
  return total;
}

function averagePrice (items) {
  if (items.length === 0) {
    return 0;
  }
  return totalCost(items) / items.length;
}

console.log('Total:', totalCost(cart).toFixed(2));
console.log('Average:', averagePrice(cart).toFixed(2));

module.exports = { totalCost, averagePrice };
