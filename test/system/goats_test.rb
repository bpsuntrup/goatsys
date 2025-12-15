require "application_system_test_case"

class GoatsTest < ApplicationSystemTestCase
  setup do
    @goat = goats(:one)
  end

  test "visiting the index" do
    visit goats_url
    assert_selector "h1", text: "Goats"
  end

  test "should create goat" do
    visit goats_url
    click_on "New goat"

    click_on "Create Goat"

    assert_text "Goat was successfully created"
    click_on "Back"
  end

  test "should update Goat" do
    visit goat_url(@goat)
    click_on "Edit this goat", match: :first

    click_on "Update Goat"

    assert_text "Goat was successfully updated"
    click_on "Back"
  end

  test "should destroy Goat" do
    visit goat_url(@goat)
    click_on "Destroy this goat", match: :first

    assert_text "Goat was successfully destroyed"
  end
end
