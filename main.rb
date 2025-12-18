# main.rb

def knight_moves(start, target)
  moves = [
    [2, 1], [2, -1], [-2, 1], [-2, -1],
    [1, 2], [1, -2], [-1, 2], [-1, -2]
  ]
  
  def in_bounds(pos)
    x = pos[0]
    y = pos[1]
    return x >= 0 && x < 8 && y >= 0 && y < 8
  end

  queue = [start]
  visited = {}
  visited[start] = nil

  while queue.length > 0
    current = queue.shift
    if current == target
      break
    end

    for move in moves
      new_x = current[0] + move[0]
      new_y = current[1] + move[1]
      next_pos = [new_x, new_y]

      if in_bounds(next_pos) && !visited.key?(next_pos)
        visited[next_pos] = current
        queue.push(next_pos)
      end
    end
  end

  path = []
  node = target
  while node != nil
    path << node
    node = visited[node]
  end
  path.reverse
end

path = knight_moves([3,3],[4,3])
puts "You made it in #{path.length - 1} moves! Here's your path:"
for step in path
  puts step.inspect
end
