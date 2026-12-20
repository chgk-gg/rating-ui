require "test_helper"

class OldTournamentsTest < ActionDispatch::IntegrationTest
  fixtures :seasons, :teams, :players, :towns, :base_rosters

  PATHS = ["/b/player/3/old_tournaments", "/b/team/2/old_tournaments"].freeze

  test "old tournaments are rendered for Turbo Frame requests" do
    PATHS.each do |path|
      get path, headers: {"Turbo-Frame" => "old-tournaments"}

      assert_response :success, path
      assert_includes response.body, '<turbo-frame id="old-tournaments">'
    end
  end

  test "old tournaments are not routable without the Turbo-Frame header" do
    PATHS.each do |path|
      get path

      assert_response :not_found, path
    end
  end
end
