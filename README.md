# Gossip Protocol Simulator

A ZeroCourse project for Course 9.1: Foundations of Distributed Systems.

## What You'll Build

Simulate epidemic-style gossip dissemination across a network of nodes. One node gets an update and gossips to random peers each round. Measure convergence speed as a function of fanout.

### Methods

| Method | Description |
|--------|-------------|
| `initialize(n, fanout:, seed:)` | Create network of n nodes |
| `infect(node_id, value)` | Start spreading an update from one node |
| `gossip_round` | Each infected node contacts fanout random peers |
| `simulate(max_rounds:)` | Run until convergence or max rounds |
| `infected_count` | Number of currently infected nodes |
| `converged?` | Check if all nodes have the same value |
| `infection_history` | Infected count after each round |
| `self.compare_fanouts(n, fanouts:)` | Compare convergence for different fanouts |

## Getting Started

1. Install dependencies: `bundle install`
2. Run the tests: `bundle exec rspec`
3. Open `lib/gossip_protocol.rb` and implement each method.

## Tips

- Start with `initialize`, `infect`, and `infected_count`.
- `gossip_round`: iterate infected nodes, each picks `fanout` random peers, spreads value.
- Use the `seed` parameter with `Random.new(seed)` for deterministic behavior.
- `infection_history` is built during `simulate` — track count after each round.
- Higher fanout = faster convergence but more messages per round.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "simulate"    # Run only specific tests
```
