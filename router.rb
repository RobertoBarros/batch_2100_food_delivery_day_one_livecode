class Router

  def initialize(meals_controller, customers_controller)
    @meals_controller = meals_controller
    @customers_controller = customers_controller
  end

  def run
    loop do
      print_actions
      action = gets.chomp.to_i
      dispatch(action)
    end
  end

  private

  def print_actions
    puts "------------------------"
    puts "1. Create Meal"
    puts "2. List all meals"
    puts "------------------------"
    puts "3. Create Customer"
    puts "4. List all customers"
    puts "------------------------"

    puts "Enter option:"
  end

  def dispatch(action)
    case action
    when 1 then @meals_controller.add
    when 2 then @meals_controller.list
    when 3 then @customers_controller.add
    when 4 then @customers_controller.list
    else
      puts "Invalid Option"
    end
  end
end
