# Base class for all game characters.
class GameCharacter
  attr_reader :health

  def initialize(health)
    @health = health
  end

  def take_hit(_damage)
    raise NotImplementedError, "Subclasses must implement take_hit"
  end

  def attack
    1
  end
end

# A wizard is defeated by any hit and attacks with spell damage.
class Wizard < GameCharacter
  def initialize(health, spell_damage)
    super(health)
    @spell_damage = spell_damage
  end

  def take_hit(_damage)
    @health = 0
    false
  end

  def attack
    @spell_damage
  end
end

# A warrior's shield absorbs damage up to its strength.
class Warrior < GameCharacter
  def initialize(health, shield)
    super(health)
    @shield = shield
  end

  def take_hit(damage)
    @health -= [damage - @shield, 0].max
    @health > 0
  end
end

def create_character
  print "Enter a wizard (1) or a warrior (2): "
  character_type = Integer(gets, exception: false)
  raise ArgumentError, "Character type must be 1 or 2" unless [1, 2].include?(character_type)

  print "Enter health: "
  health = Integer(gets, exception: false)
  raise ArgumentError, "Health must be a positive integer" unless health&.positive?

  if character_type == 1
    print "Enter spell damage: "
    spell_damage = Integer(gets, exception: false)
    raise ArgumentError, "Spell damage must be non-negative" unless spell_damage&.nonnegative?

    Wizard.new(health, spell_damage)
  else
    print "Enter shield strength: "
    shield = Integer(gets, exception: false)
    raise ArgumentError, "Shield strength must be non-negative" unless shield&.nonnegative?

    Warrior.new(health, shield)
  end
end

def run_battle(characters)
  attacker_index = 0
  defender_index = 1
  no_damage_turns = 0

  loop do
    attacker = characters[attacker_index]
    defender = characters[defender_index]
    damage = attacker.attack
    health_before = defender.health

    puts "Character #{attacker_index + 1} attacks for #{damage} damage"
    survived = defender.take_hit(damage)
    puts "Character #{defender_index + 1} has #{defender.health} health points left"

    unless survived
      puts "Character #{defender_index + 1} died"
      puts "Character #{attacker_index + 1} wins"
      return attacker_index
    end

    no_damage_turns = defender.health == health_before ? no_damage_turns + 1 : 0
    if no_damage_turns >= 2
      puts "Neither character can damage the other; the battle is a draw"
      return nil
    end

    attacker_index, defender_index = defender_index, attacker_index
  end
end

if $PROGRAM_NAME == __FILE__
  puts "Create character 1"
  first = create_character
  puts "Create character 2"
  second = create_character
  puts "The battle begins!"
  run_battle([first, second])
end
