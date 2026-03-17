require_relative 'board'
require_relative 'player'

class Game
  def initialize
  	@board = Board.new
  	@player1 = Player.new("X")
  	@player2 = Player.new("O")
  	@current_player = @player1
end

def switch_player
	@current_player = @current_player == @player1 ? @player2 : @player1
end

def play
	loop do
       @board.display
       puts "Player #{@current_player.symbol}, chose a option (0-8)"
       move = gets.to_i

       if @board.update(move, @current_player.symbol)
       	if @board.winner?
       		@board.display
       		puts "Player #{@current_player.symbol} Win!"
       		break
       	elsif @board.full?
       		@board.display
       		puts "draw!"
       		break
       	end
       	switch_player
       else puts "invalid position, try again."
       end
   end
end
end

game = Game.new
game.play