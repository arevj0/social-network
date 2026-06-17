require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = users(:one)
  end

  test "valid user from fixture" do
    assert @user.valid?
  end

  test "invalid without email" do
    @user.email = nil
    assert_not @user.valid?
  end

  test "invalid without name" do
    @user.name = nil
    assert_not @user.valid?
  end

  test "invalid with duplicate email" do
    duplicate = @user.dup
    duplicate.email = @user.email
    assert_not duplicate.valid?
  end

  test "invalid with short password" do
    user = User.new(email: "new@example.com", name: "New", password: "123")
    assert_not user.valid?
  end

  test "default role is user" do
    assert @user.user?
  end

  test "moderator role works" do
    mod = users(:moderator)
    assert mod.moderator?
  end

  test "follow and unfollow another user" do
    alice = users(:one)
    bob = users(:two)

    alice.follow(bob)
    assert alice.following?(bob)

    alice.unfollow(bob)
    assert_not alice.following?(bob)
  end

  test "debug fixture state" do
    puts ActiveRecord::FixtureSet.all_loaded_fixtures["users"].fixtures.keys.inspect
    puts User.all.pluck(:name, :email).inspect
  end

  test "banned user can be flagged" do
    @user.update(banned: true)
    assert @user.banned?
  end
end

