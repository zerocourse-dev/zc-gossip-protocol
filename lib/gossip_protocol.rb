# frozen_string_literal: true

# Gossip Protocol Simulator
#
# Simulate epidemic-style gossip dissemination across a network of nodes.
# Measure how quickly updates converge based on fanout and network size.
#
# Implement in order:
#   1. Node — holds a value and tracks infection state
#   2. GossipNetwork — manages nodes, runs gossip rounds
#   3. simulate — run until convergence, return stats

class GossipProtocol
  # A node in the gossip network.
  Node = Struct.new(:id, :value, :infected, :round_infected, keyword_init: true)

  attr_reader :nodes, :fanout, :rounds

  # Initialize a gossip network.
  #
  # @param num_nodes [Integer] number of nodes
  # @param fanout [Integer] peers contacted per round
  # @param seed [Integer] random seed for reproducibility
  #
  # Example:
  #   gp = GossipProtocol.new(10, fanout: 2, seed: 42)
  #   gp.nodes.size  # => 10
  def initialize(num_nodes, fanout: 2, seed: 42)
    raise NotImplementedError, "Implement GossipProtocol#initialize"
  end

  # Infect a node with an update (set its value).
  #
  # @param node_id [Integer] the node to infect
  # @param value [Object] the value to spread
  # @return [Node]
  def infect(node_id, value)
    raise NotImplementedError, "Implement GossipProtocol#infect"
  end

  # Run one gossip round. Each infected node contacts `fanout` random peers
  # and spreads its value to them.
  #
  # @return [Integer] number of newly infected nodes this round
  def gossip_round
    raise NotImplementedError, "Implement GossipProtocol#gossip_round"
  end

  # Run gossip rounds until all nodes are infected or max_rounds reached.
  #
  # @param max_rounds [Integer] safety limit
  # @return [Hash] { rounds:, infected_count:, converged: }
  def simulate(max_rounds: 100)
    raise NotImplementedError, "Implement GossipProtocol#simulate"
  end

  # Return the number of currently infected nodes.
  #
  # @return [Integer]
  def infected_count
    raise NotImplementedError, "Implement GossipProtocol#infected_count"
  end

  # Check if all nodes have the same value (converged).
  #
  # @return [Boolean]
  def converged?
    raise NotImplementedError, "Implement GossipProtocol#converged?"
  end

  # Return the infection history: how many nodes were infected after each round.
  #
  # @return [Array<Integer>]
  def infection_history
    raise NotImplementedError, "Implement GossipProtocol#infection_history"
  end

  # Compare convergence speed for different fanout values.
  #
  # @param num_nodes [Integer] network size
  # @param fanouts [Array<Integer>] fanout values to compare
  # @param seed [Integer] random seed
  # @return [Hash] { fanout => rounds_to_converge }
  def self.compare_fanouts(num_nodes, fanouts:, seed: 42)
    raise NotImplementedError, "Implement GossipProtocol.compare_fanouts"
  end
end
