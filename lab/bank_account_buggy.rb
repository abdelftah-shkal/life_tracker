# =============================================================================
# Phase 2 — The AI Audit: Bank Account
#
# This script was "written by AI." It has exactly 5 mistakes:
#   - 2 syntax errors  (Ruby won't even run until these are fixed)
#   - 3 logic flaws    (Ruby runs but produces wrong results)
#
# Your job: find all 5, add a comment above each bug, then fix them.
# Use this format for your comments:
#   # BUG [n]: [what is wrong] → FIX: [what it should be]
# =============================================================================

class BankAccount
  attr_reader :balance, :owner

  def initialize(owner, initial_balance)
    @owner   = owner
    @balance = initial_balance
    @rate    = 0.05
  end

  def deposit(amount)
    # BUG Logic 1: deposit subtracts instead of adding money → FIX: increase the balance by the deposit amount
    if amount > 0
      @balance += amount
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts "  Error: Deposit amount must be positive."
    end
  end

  def withdraw(amount)
    # BUG Logic 3: withdraw does not prevent overdraft → FIX: check the balance and refuse withdrawals that are too large
    if amount > @balance
      puts "  Error: Insufficient funds. Balance: $#{"%.2f" % @balance}"
    else
      @balance -= amount
      puts "  New balance: $#{"%.2f" % @balance}"
    end
      # BUG Syntax 2: missing end after withdraw definition → FIX: add the missing end keyword for the method
  end

  def apply_interest
    # BUG Logic 4: apply_interest replaces balance with interest only → FIX: add the interest to the current balance
    @balance += @balance * @rate
    puts "  New balance: $#{"%.2f" % @balance}"
  end

  def display_info
    # BUG Syntax 5: invalid interpolation for balance → FIX: use #{} around @balance
    puts "Owner  : #{@owner}"
    puts "Balance: $#{"%.2f" % @balance}"
  end
end

# --- Script entry point ---

account = BankAccount.new("Alice", 1000)

puts "=== Account Info ==="
account.display_info
puts

puts "Depositing $500..."
account.deposit(500)
puts

puts "Withdrawing $200..."
account.withdraw(200)
puts

puts "Applying 5% interest..."
account.apply_interest
puts

puts "Attempting to overdraw $2000..."
account.withdraw(2000)
puts
account.display_info
