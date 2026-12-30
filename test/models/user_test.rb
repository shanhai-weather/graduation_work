require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "名前が空の場合は無効になる" do
    user = User.new(
      name: "",
      email: "test@example.com",
      password: "password",
      password_confirmation: "password"
    )

    assert_not user.valid?
    assert_includes user.errors[:name], "を入力してください"
  end
end
