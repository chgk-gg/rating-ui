require "test_helper"

class TournamentsMetadataJobTest < ActiveSupport::TestCase
  TOURNAMENT_ID = 990_001

  def import(attributes)
    tournament = {
      "id" => TOURNAMENT_ID,
      "name" => "Test Tournament",
      "dateStart" => "2019-04-26T15:00:00+00:00",
      "dateEnd" => "2019-04-30T15:00:00+00:00",
      "rating" => false
    }.merge(attributes)

    ChgkInfo::APIClient.any_instance.stubs(:all_tournaments).returns([tournament], [])
    TournamentsMetadataJob.perform_now("all")
    Tournament.find_by(id: TOURNAMENT_ID)
  end

  test "tournaments in the mak rating system are marked as old rating tournaments" do
    assert_equal true, import("ratingSystems" => ["mak"]).in_old_rating
  end

  test "tournaments in other rating systems are not marked as old rating tournaments" do
    assert_equal false, import("ratingSystems" => ["chgkgg"]).in_old_rating
  end

  test "tournaments without rating systems are not marked as old rating tournaments" do
    assert_equal false, import({}).in_old_rating
  end
end
