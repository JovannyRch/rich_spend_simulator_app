import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../people/data/local_wealthy_person_repository.dart';
import '../../items/data/local_purchasable_item_repository.dart';
import '../../items/models/purchasable_item.dart';
import '../../people/models/wealthy_person.dart';
import '../state/spending_manager.dart';
import '../../people/ui/wealthy_person_selector.dart';
import '../../../core/services/currency_service.dart';
import '../../../core/services/sound_service.dart';
import '../../../core/services/rating_service.dart';
import '../../../core/ads/ad_service_factory.dart';
import '../../../core/ads/ad_config.dart';
import '../../../core/ads/widgets/banner_ad_widget.dart';
import 'widgets/fortune_progress_bar.dart';

class SimulatorScreen extends StatefulWidget {
  const SimulatorScreen({super.key});

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  late SpendingManager spendingManager;
  late CurrencyService currencyService;
  final _soundService = SoundService();
  final _ratingService = RatingService();
  static const _adConfig = AdConfig.production; // Enable production ads
  final _adService = AdServiceFactory.create(AdConfig.production);
  final _peopleRepo = LocalWealthyPersonRepository();
  final _itemsRepo = LocalPurchasableItemRepository();

  List<WealthyPerson> _people = [];
  List<PurchasableItem> _items = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    currencyService = CurrencyService();
    _loadData();
  }

  @override
  void dispose() {
    _soundService.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final people = await _peopleRepo.getAll();
    final items = await _itemsRepo.getAll();
    final featured = await _peopleRepo.getFeatured();

    setState(() {
      _people = people;
      _items = items;
      spendingManager = SpendingManager(wealthyPerson: featured);
      _isLoading = false;
    });
  }

  void _selectWealthyPerson() {
    showDialog(
      context: context,
      builder: (context) => WealthyPersonSelector(
        currentPerson: spendingManager.wealthyPerson,
        people: _people,
        onPersonSelected: _handlePersonSelected,
        currencyService: currencyService,
      ),
    );
  }

  void _handlePersonSelected(WealthyPerson person) {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      spendingManager = SpendingManager(wealthyPerson: person);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.nowSpending(person.name)),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleBuyItem(PurchasableItem item) {
    final l10n = AppLocalizations.of(context)!;
    final success = spendingManager.buyItem(item);
    if (success) {
      _soundService.playCashRegisterSound();
      setState(() {
        // UI updates after successful purchase
      });
    } else {
      // Show feedback when purchase fails
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.insufficientFunds),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _handleBuyMultiple(PurchasableItem item, int quantity) {
    final l10n = AppLocalizations.of(context)!;
    int successCount = 0;

    for (int i = 0; i < quantity; i++) {
      if (spendingManager.buyItem(item)) {
        successCount++;
      } else {
        break; // Stop when can't afford more
      }
    }

    setState(() {
      // UI updates after purchases
    });

    if (successCount > 0) {
      _soundService.playCashRegisterSound();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.boughtItems(successCount, item.name)),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.insufficientFunds),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleWatchAdForMoney() async {
    final l10n = AppLocalizations.of(context)!;

    // Load rewarded ad
    final loaded = await _adService.loadRewardedAd();
    if (!loaded) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adNotAvailable),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    // Show rewarded ad
    final rewardGranted = await _adService.showRewardedAd();

    if (rewardGranted && mounted) {
      // Grant reward: add $1 billion to remaining fortune
      setState(() {
        spendingManager.remainingFortune += 1000000000; // $1 billion
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.moneyEarned),
          duration: const Duration(seconds: 3),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Widget _buildAnimatedFortuneDisplay() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: Text(
        currencyService.formatAmountFull(spendingManager.remainingFortune),
        key: ValueKey<double>(spendingManager.remainingFortune),
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: spendingManager.remainingFortune > 0
              ? Colors.green
              : Colors.red,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      /* appBar: AppBar(
        title: Text(l10n.appTitle),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: _selectWealthyPerson,
            tooltip: l10n.selectPerson,
          ),
        ],
      ), */
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  // Fixed top section - Fortune display
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                spendingManager.wealthyPerson.image,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 70,
                                    height: 70,
                                    color: Colors.grey.shade300,
                                    child: Icon(
                                      Icons.person,
                                      size: 40,
                                      color: Colors.grey.shade600,
                                    ),
                                  );
                                },
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        width: 70,
                                        height: 70,
                                        color: Colors.grey.shade200,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            value:
                                                loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                : null,
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      );
                                    },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spendingManager.wealthyPerson.name,
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.netWorth(
                                      currencyService.formatAmount(
                                        spendingManager.wealthyPerson.netWorth,
                                      ),
                                    ),
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                OutlinedButton.icon(
                                  onPressed: _selectWealthyPerson,
                                  icon: const Icon(Icons.swap_horiz, size: 18),
                                  label: Text(l10n.change),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.deepPurple,
                                    side: const BorderSide(
                                      color: Colors.deepPurple,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                IconButton(
                                  onPressed: () =>
                                      _ratingService.requestReview(),
                                  icon: const Icon(Icons.star_border),
                                  tooltip: l10n.rateApp,
                                  style: IconButton.styleFrom(
                                    foregroundColor: Colors.amber,
                                    backgroundColor: Colors.amber.shade50,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.remainingFortune,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        _buildAnimatedFortuneDisplay(),
                        const SizedBox(height: 16),
                        FortuneProgressBar(
                          currentAmount: spendingManager.remainingFortune,
                          initialAmount: spendingManager.wealthyPerson.netWorth,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _handleWatchAdForMoney,
                          icon: const Icon(Icons.play_circle_outline),
                          label: Text(l10n.watchAdToEarn),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Scrollable list of purchasable items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _items.length,
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        final quantity = spendingManager.getQuantity(item.id);
                        final canAfford = spendingManager.canAfford(item);

                        return AnimatedScale(
                          scale: 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: AnimatedOpacity(
                            opacity: canAfford ? 1.0 : 0.6,
                            duration: const Duration(milliseconds: 300),
                            child: Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              elevation: canAfford ? 2 : 1,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        item.image,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Container(
                                                width: 60,
                                                height: 60,
                                                color: Colors.grey.shade300,
                                                child: Icon(
                                                  Icons.shopping_bag,
                                                  color: Colors.grey.shade600,
                                                ),
                                              );
                                            },
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null)
                                            return child;
                                          return Container(
                                            width: 60,
                                            height: 60,
                                            color: Colors.grey.shade200,
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                value:
                                                    loadingProgress
                                                            .expectedTotalBytes !=
                                                        null
                                                    ? loadingProgress
                                                              .cumulativeBytesLoaded /
                                                          loadingProgress
                                                              .expectedTotalBytes!
                                                    : null,
                                                strokeWidth: 2,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            currencyService.formatAmount(
                                              item.price,
                                            ),
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          AnimatedSwitcher(
                                            duration: const Duration(
                                              milliseconds: 300,
                                            ),
                                            transitionBuilder:
                                                (child, animation) {
                                                  return FadeTransition(
                                                    opacity: animation,
                                                    child: SlideTransition(
                                                      position: Tween<Offset>(
                                                        begin: const Offset(
                                                          0,
                                                          -0.5,
                                                        ),
                                                        end: Offset.zero,
                                                      ).animate(animation),
                                                      child: child,
                                                    ),
                                                  );
                                                },
                                            child: quantity > 0
                                                ? Padding(
                                                    key: ValueKey<int>(
                                                      quantity,
                                                    ),
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 8,
                                                        ),
                                                    child: Text(
                                                      l10n.owned(quantity),
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors
                                                            .blue
                                                            .shade700,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox.shrink(
                                                    key: ValueKey<int>(0),
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      children: [
                                        _AnimatedBuyButton(
                                          canAfford: canAfford,
                                          onPressed: () => _handleBuyItem(item),
                                          label: l10n.buy,
                                        ),
                                        if (canAfford)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 8,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                OutlinedButton.icon(
                                                  onPressed: () =>
                                                      _handleBuyMultiple(
                                                        item,
                                                        10,
                                                      ),
                                                  icon: const Icon(
                                                    Icons.add,
                                                    size: 16,
                                                  ),
                                                  label: const Text(
                                                    'x10',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Colors
                                                        .deepPurple
                                                        .shade50,
                                                    foregroundColor:
                                                        Colors.deepPurple,
                                                    side: BorderSide(
                                                      color: Colors
                                                          .deepPurple
                                                          .shade200,
                                                    ),
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                    minimumSize: const Size(
                                                      60,
                                                      32,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                OutlinedButton.icon(
                                                  onPressed: () =>
                                                      _handleBuyMultiple(
                                                        item,
                                                        100,
                                                      ),
                                                  icon: const Icon(
                                                    Icons.add_circle,
                                                    size: 16,
                                                  ),
                                                  label: const Text(
                                                    'x100',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  style: OutlinedButton.styleFrom(
                                                    backgroundColor: Colors
                                                        .deepPurple
                                                        .shade100,
                                                    foregroundColor:
                                                        Colors.deepPurple,
                                                    side: BorderSide(
                                                      color: Colors
                                                          .deepPurple
                                                          .shade300,
                                                    ),
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                    minimumSize: const Size(
                                                      70,
                                                      32,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            BannerAdWidget(adService: _adService, config: _adConfig),
          ],
        ),
      ),
    );
  }
}

class _AnimatedBuyButton extends StatefulWidget {
  final bool canAfford;
  final VoidCallback onPressed;
  final String label;

  const _AnimatedBuyButton({
    required this.canAfford,
    required this.onPressed,
    required this.label,
  });

  @override
  State<_AnimatedBuyButton> createState() => _AnimatedBuyButtonState();
}

class _AnimatedBuyButtonState extends State<_AnimatedBuyButton> {
  bool _isPressed = false;

  void _handleTap() {
    if (!widget.canAfford) return;

    setState(() => _isPressed = true);
    widget.onPressed();

    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() => _isPressed = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.9 : 1.0,
      duration: const Duration(milliseconds: 100),
      child: ElevatedButton(
        onPressed: widget.canAfford ? _handleTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade300,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: Text(widget.label),
      ),
    );
  }
}
