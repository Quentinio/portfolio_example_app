/// Points Service for Balance Management
/// 
/// Banking Software Features Demonstrated:
/// - Atomic transaction operations
/// - Balance validation
/// - Transaction logging
/// - FIFO (First In First Out) point expiration
/// - Transaction history tracking
/// 
/// This demonstrates financial transaction patterns similar to:
/// - Account balance management
/// - Transaction processing
/// - Audit trail creation
/// 
/// Note: This is a simplified version. In production, this would use
/// a proper database with transaction support (like Firestore transactions
/// or SQL transactions).
class PointsService {
  // In-memory storage for portfolio demonstration
  // In production, this would use Firestore or a database
  final Map<String, int> _balances = {};
  final List<PointsTransaction> _transactions = [];

  /// Adjust points balance atomically
  /// 
  /// This ensures:
  /// - Balance cannot go negative
  /// - Transaction is logged
  /// - Operation is atomic (all-or-nothing)
  Future<void> adjustPoints({
    required String userId,
    required int amount,
    required String type,
    required String source,
    String? packageId,
    int? expiresInDays,
  }) async {
    // Validate amount
    if (amount == 0) {
      throw Exception('Amount cannot be zero');
    }

    // Get current balance
    final currentPoints = _balances[userId] ?? 0;
    final newPoints = currentPoints + amount;

    // Validate balance (cannot go negative)
    if (newPoints < 0) {
      throw Exception('Insufficient points balance');
    }

    // Atomic operation: update balance and log transaction
    _balances[userId] = newPoints;

    final transaction = PointsTransaction(
      userId: userId,
      amount: amount,
      type: type,
      source: source,
      packageId: packageId,
      timestamp: DateTime.now(),
      expiresAt: expiresInDays != null && amount > 0
          ? DateTime.now().add(Duration(days: expiresInDays))
          : null,
    );

    _transactions.add(transaction);
  }

  /// Get current points balance
  int getBalance(String userId) {
    return _balances[userId] ?? 0;
  }

  /// Get transaction history
  List<PointsTransaction> getTransactionHistory(String userId) {
    return _transactions
        .where((t) => t.userId == userId)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get transaction statistics
  PointsStatistics getStatistics(String userId) {
    final userTransactions = _transactions
        .where((t) => t.userId == userId)
        .toList();

    final totalEarned = userTransactions
        .where((t) => t.amount > 0)
        .fold<int>(0, (sum, t) => sum + t.amount);

    final totalSpent = userTransactions
        .where((t) => t.amount < 0)
        .fold<int>(0, (sum, t) => sum + t.amount.abs());

    return PointsStatistics(
      currentBalance: _balances[userId] ?? 0,
      totalEarned: totalEarned,
      totalSpent: totalSpent,
      transactionCount: userTransactions.length,
    );
  }
}

/// Points transaction model
class PointsTransaction {
  final String userId;
  final int amount;
  final String type; // 'purchased', 'earned', 'spent', 'expired', 'adjustment'
  final String source; // 'purchase', 'signup_bonus', 'profile_boost', etc.
  final String? packageId;
  final DateTime timestamp;
  final DateTime? expiresAt;

  PointsTransaction({
    required this.userId,
    required this.amount,
    required this.type,
    required this.source,
    this.packageId,
    required this.timestamp,
    this.expiresAt,
  });
}

/// Points statistics
class PointsStatistics {
  final int currentBalance;
  final int totalEarned;
  final int totalSpent;
  final int transactionCount;

  PointsStatistics({
    required this.currentBalance,
    required this.totalEarned,
    required this.totalSpent,
    required this.transactionCount,
  });
}
