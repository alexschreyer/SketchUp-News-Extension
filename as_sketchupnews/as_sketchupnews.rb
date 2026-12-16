# ==================
# Main file for SketchUpNews
# ==================


require 'sketchup'


# ==================


module AS_Extensions

  module AS_SketchupNews


    # ==================
    
    def self.show_url(title, url)
      # Show website in an HtmlDialog, reusing an existing open dialog
      if @active_html_dialog && @active_html_dialog.visible?
        @active_html_dialog.set_url(url)
        @active_html_dialog.bring_to_front
        return
      end

      @active_html_dialog = UI::HtmlDialog.new(
        dialog_title: title,
        width: 1000,
        height: 600,
        style: UI::HtmlDialog::STYLE_DIALOG,
        preferences_key: title.gsub(/\s+/, '_')
      )
      @active_html_dialog.set_on_closed { @active_html_dialog = nil }
      @active_html_dialog.set_url(url)
      @active_html_dialog.show
      @active_html_dialog.center
    end # show_url


    def self.show_news
      # Browse news using HtmlDialog
      show_url(@exttitle, 'https://sketchupfordesign.com/news-display/')
    end # show_news


    # ==================


    if !file_loaded?(__FILE__)

      # Add submenu to the SketchUp Help menu
      menu = UI.menu('Help').add_submenu(@exttitle)
      menu.add_item('Show SketchUp News') { show_news }
      menu.add_separator
      menu.add_item('Help') { show_url("#{@exttitle} - Help", 'https://alexschreyer.net/projects/sketchup-news-plugin/') }
      menu.add_item('Support this Extension') { UI.openURL('https://alexschreyer.net/support') }

      # Let Ruby know we have loaded this file
      file_loaded(__FILE__)

    end # if


    # ==================


  end # module AS_SketchupNews

end # module AS_Extensions


# ==================
