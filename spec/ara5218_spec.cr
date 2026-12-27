require "spec"
require "../src/ara5218"

describe Ara5218 do
  it "identifies itself in three languages" do
    Ara5218.summary("en").should contain("ARA 5218")
    Ara5218.summary("pt").should contain("ARA 5218")
    Ara5218.summary("es").should contain("ARA 5218")
  end

  it "has ideas in EN, PT and ES" do
    Ara5218::IDEAS.size.should eq(4)
    Ara5218::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5218.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5218::Task.new("a", true), Ara5218::Task.new("b")]
    Ara5218.tasks_done(tasks).should eq(1)
    guests = [Ara5218::Guest.new("Ana", 1, true), Ara5218::Guest.new("Bob", 2)]
    Ara5218.confirmed_count(guests).should eq(1)
    Ara5218.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5218.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5218::Moment.new("20:00", "toast"), Ara5218::Moment.new("19:00", "arrival")]
    Ara5218.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5218.search_ideas("", "en").size.should eq(4)
    Ara5218.privacy_note("en").should contain("device")
    Ara5218.privacy_note("pt").should contain("aparelho")
    Ara5218.privacy_note("es").should contain("dispositivo")
  end
end
