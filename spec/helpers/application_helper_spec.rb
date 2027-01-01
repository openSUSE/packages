require "rails_helper"

RSpec.describe ApplicationHelper do
  it "splits text into list items with their depth, and keeps the line breaks" do
    text = "Intro\n\n- Update to 9.2:\n  * Fix a\n    crash\n      code\n    + CVE-2026-1\n-----\n\n- Done\n\n  more\n\nOutro"

    expect(helper.text_items(text)).to eq([
      [ nil, "Intro" ], [ 0, "Update to 9.2:" ], [ 1, "Fix a\ncrash\n  code" ], [ 2, "CVE-2026-1\n-----" ], [ 0, "Done\n\nmore" ], [ nil, "Outro" ]
    ])
    expect(helper.text_items(nil)).to eq([])
  end

  it "shows the exact date as the tooltip of a relative date" do
    time = 3.days.ago

    expect(helper.time_tag(time)).to include(%(title="#{time.utc.strftime("%Y-%m-%d %H:%M")} UTC"), ">3 days ago<")
  end

  it "splits only a long text, and never inside an item" do
    items = Array.new(8) { [ 0, "a\nb\nc" ] }

    expect(helper.split_items(items)).to eq([ items.first(5), items.last(3) ])
    expect(helper.split_items(items.first(6))).to eq([ items.first(6), [] ])
  end
end
