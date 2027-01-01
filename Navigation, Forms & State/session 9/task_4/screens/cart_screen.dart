
ElevatedButton(
  onPressed: () {
    context.read<CartProvider>().remove(p);
  },
  child: const Text('Remove'),
)
