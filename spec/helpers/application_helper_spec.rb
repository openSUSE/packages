require "rails_helper"

RSpec.describe ApplicationHelper do
  it "shows the exact date as the tooltip of a relative date" do
    time = 3.days.ago

    expect(helper.time_tag(time)).to include(%(title="#{time.utc.strftime("%Y-%m-%d %H:%M")} UTC"), ">3 days ago<")
  end
end
