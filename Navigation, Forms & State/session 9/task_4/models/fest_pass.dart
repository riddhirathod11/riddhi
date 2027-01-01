4.<p>Finish 'fest_cart' by stopping the same pass from being added twice: in CatalogueScreen, an 'Add' button becomes 'Added' and disabled (`onPressed: null`) when 
that pass is in the cart, and works again after removal on CartScreen. Test: add all four, remove Workshop, check the total reads ₹800, add it again, then submit the 
folder. Hint: `contains` compares object identity, so define the four passes once in a top-level list.</p>

  
class FestPass {
  final String name;
  final double price;

  const FestPass({
    required this.name,
    required this.price,
  });
}

// Define all four passes only once.
final List<FestPass> festPasses = [
  FestPass(name: 'Day-1 Pass', price: 150),
  FestPass(name: 'Day-2 Pass', price: 150),
  FestPass(name: 'Workshop Pass', price: 300),
  FestPass(name: 'All-Access Pass', price: 500),
];
