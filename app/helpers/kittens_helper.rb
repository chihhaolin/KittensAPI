module KittensHelper
  def stat_bar(value, max: 10)
    value = value.to_i
    pct = [ [ (value.to_f / max * 100).round, 0 ].max, 100 ].min
    content_tag(:span, class: "stat-bar") do
      concat(content_tag(:span, content_tag(:span, "", style: "width: #{pct}%;"), class: "bar"))
      concat(content_tag(:span, "#{value}/#{max}", class: "num"))
    end
  end
end
