# Advent of Code

My repository for Advent of Code solutions.

> Advent of Code is an Advent calendar of small programming puzzles for a
variety of skill sets and skill levels that can be solved in any programming
language you like.

You can read more about it here:
[Advent of Code](https://adventofcode.com/about).

## AoCDay

```bash
# Install dependencies
gem install activesupport

# Create your first day
cat > day_01.rb << 'EOF'
class Day01 < AoCDay
  def initialize(data)
    @lines = data.split("\n")
  end

  def part1
    # Your solution here
  end

  def part2
    # Your solution here
  end
end
EOF

# Add your input files
mkdir -p inputs outputs
echo "your example input" > inputs/example_01.txt
echo "your puzzle input" > inputs/input_01.txt

# Run with example input
ruby day_01.rb

# Run with actual puzzle input
ATTEMPT=true ruby day_01.rb

# Run tests
TEST=true ruby day_01.rb
```

### Documentation

```bash
# Install dependencies
gem install yard

# Generate docs with YARD
yard doc aocday.rb --output-dir ./docs

# Start documentation server
yard server
```
