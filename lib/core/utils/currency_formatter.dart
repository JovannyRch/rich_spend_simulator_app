String formatCurrency(double amount) {
  if (amount >= 1000000000) {
    return '\$${(amount / 1000000000).toStringAsFixed(2)}B';
  } else if (amount >= 1000000) {
    return '\$${(amount / 1000000).toStringAsFixed(2)}M';
  } else if (amount >= 1000) {
    return '\$${(amount / 1000).toStringAsFixed(2)}K';
  } else {
    return '\$${amount.toStringAsFixed(2)}';
  }
}
