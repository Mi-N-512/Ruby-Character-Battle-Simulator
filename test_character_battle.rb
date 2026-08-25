require "minitest/autorun"
require_relative "character_battle"

class CharacterBattleTest < Minitest::Test
  def test_wizard_uses_spell_damage
    assert_equal 7, Wizard.new(10, 7).attack
  end

  def test_wizard_is_defeated_by_any_hit
    wizard = Wizard.new(10, 7)
    refute wizard.take_hit(1)
    assert_equal 0, wizard.health
  end

  def test_warrior_shield_absorbs_damage
    warrior = Warrior.new(10, 5)
    assert warrior.take_hit(4)
    assert_equal 10, warrior.health
  end

  def test_warrior_is_defeated_at_zero_health
    warrior = Warrior.new(3, 1)
    refute warrior.take_hit(4)
    assert_equal 0, warrior.health
  end

  def test_two_shielded_warriors_draw
    output, = capture_io do
      assert_nil run_battle([Warrior.new(10, 1), Warrior.new(10, 1)])
    end
    assert_includes output, "battle is a draw"
  end
end
