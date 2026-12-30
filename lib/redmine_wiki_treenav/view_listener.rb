# frozen_string_literal: true

module RedmineWikiTreenav
  class ViewListener < Redmine::Hook::ViewListener
    render_on :view_layouts_base_html_head, partial: 'wiki_treenav/html_head'
    # Addy: the tree lives INSIDE the core wiki sidebar (under the "Wiki" heading)
    # instead of a second column appended to #main.
    render_on :view_wiki_show_sidebar_bottom, partial: 'wiki_treenav/sidebar'
  end
end
