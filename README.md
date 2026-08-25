# Ruby Character Battle Simulator

An interactive, turn-based duel between two fantasy characters. Wizards attack with configurable spell damage but are defeated by any hit. Warriors use the base attack and reduce incoming damage with a configurable shield.

The first character attacks first, turns alternate while the defender survives, and the simulator announces the winner. If neither character can damage the other for a complete round, the battle ends as a draw instead of looping forever. Input validation rejects unsupported character types and invalid attributes.

## Requirements

Ruby 3.0 or later. The tests use Ruby's bundled Minitest library.

## Run

```sh
ruby character_battle.rb
```

Run the tests with:

```sh
ruby test_character_battle.rb
```
