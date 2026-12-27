require "spec"
require "../src/ara5243"

describe Ara5243 do
  it "identifies itself in three languages" do
    Ara5243.summary("en").should contain("ARA 5243")
    Ara5243.summary("pt").should contain("ARA 5243")
    Ara5243.summary("es").should contain("ARA 5243")
  end

  it "has ideas in EN, PT and ES" do
    Ara5243::IDEAS.size.should eq(4)
    Ara5243::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5243.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5243::Task.new("a", true), Ara5243::Task.new("b")]
    Ara5243.tasks_done(tasks).should eq(1)
    guests = [Ara5243::Guest.new("Ana", 1, true), Ara5243::Guest.new("Bob", 2)]
    Ara5243.confirmed_count(guests).should eq(1)
    Ara5243.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5243.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5243::Moment.new("20:00", "toast"), Ara5243::Moment.new("19:00", "arrival")]
    Ara5243.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5243.search_ideas("", "en").size.should eq(4)
    Ara5243.privacy_note("en").should contain("device")
    Ara5243.privacy_note("pt").should contain("aparelho")
    Ara5243.privacy_note("es").should contain("dispositivo")
  end
end
