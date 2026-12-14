function greet (name) {
  if (name === undefined) {
    return 'Hello, stranger';
  }
  return 'Hello, ' + name;
}

const names = ['Ana', 'Luis', undefined];

for (const name of names) {
  console.log(greet(name));
}

console.log('Done');
