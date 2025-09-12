require 'time'

class DDQR_ATM
  MIN_WITHDRAWAL_AMOUNT = 100
  STARTING_BALANCE = 500

  def initialize
    @balance = STARTING_BALANCE
    @transactions = []
  end

  def deposit(amount)
    if amount <= 0
      puts "\nAmount must be greater than 0."
      return
    end

    @balance += amount
    add_transaction("Deposit", amount)
    print_receipt("Deposit", amount)
  end

  def withdraw(amount)
    if amount < MIN_WITHDRAWAL_AMOUNT
      puts "\nMinimum withdrawal amount is #{MIN_WITHDRAWAL_AMOUNT}."
      return
    end

    if amount > @balance
      puts "\nInsufficient funds! Your balance is #{@balance}."
      return
    end

    @balance -= amount
    add_transaction("Withdrawal", amount)
    print_receipt("Withdrawal", amount)
  end

  def show_balance
    puts "Your current balance is: #{@balance}"
  end

  def view_passbook
    puts "\n---------- Passbook Transactions ----------"
    if @transactions.empty?
      puts "\nNo transactions yet."
    else
      @transactions.each_with_index do |tx, index|
        puts "#{index + 1}. [#{tx[:timestamp]}] #{tx[:type]}: #{tx[:amount]} | Balance after: #{tx[:balance]}"
      end
    end
    puts "-------------------------------------------\n"
  end

  def run
    loop do
      puts "\n**********************************"
      puts "-------- DDQR ATM Menu --------"
      puts "1: Show balance"
      puts "2: Deposit money"
      puts "3: Withdraw money"
      puts "4: View passbook"
      puts "5: Exit"
      print "Select an option from 1 to 5: "
      choice = gets.chomp
      puts "**********************************"


      case choice
      when "1"
        show_balance
      when "2"
        print "\nEnter deposit amount: "
        amount = gets.chomp.to_i
        deposit(amount)
      when "3"
        print "\nEnter withdrawal amount: "
        amount = gets.chomp.to_i
        withdraw(amount)
      when "4"
        view_passbook
      when "5"
        puts "\nThank you for using the ATM. Goodbye!"
        break
      else
        puts "\nInvalid option. Please select 1 to 5."
      end
    end
  end

  private

  def add_transaction(type, amount)
    @transactions << {
      type: type,
      amount: amount,
      balance: @balance,
      timestamp: Time.now.strftime("%Y-%m-%d %H:%M:%S")
    }
  end

  def print_receipt(type, amount)
    puts "\n--- Transaction Receipt ---"
    puts "Transaction Type: #{type}"
    puts "Transaction Amount: #{amount}"
    puts "Updated Balance: #{@balance}"
    puts "----------------------------\n\n"
  end
end

atm = DDQR_ATM.new
atm.run