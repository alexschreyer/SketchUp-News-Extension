=begin

Copyright 2013-2026, Alexander C. Schreyer
All rights reserved

THIS SOFTWARE IS PROVIDED 'AS IS' AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHOR OR ANY COPYRIGHT HOLDER BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY ARISING FROM, OUT OF OR IN CONNECTION WITH THIS SOFTWARE OR THE USE OR OTHER DEALINGS IN THIS SOFTWARE.

WHERE APPLICABLE, THIRD-PARTY MATERIALS AND THIRD-PARTY PLATFORMS ARE PROVIDED 'AS IS' AND THE USER OF THIS SOFTWARE ASSUMES ALL RISK AND LIABILITY REGARDING ANY USE OF (OR RESULTS OBTAINED THROUGH) THIRD-PARTY MATERIALS OR THIRD-PARTY PLATFORMS.

License:        GPL (https://www.gnu.org/licenses/gpl-3.0.html)

Author :        Alexander Schreyer, www.alexschreyer.net, mail@alexschreyer.net

Website:        https://www.alexschreyer.net/projects/sketchup-news-plugin/

Name :          News Viewer for SketchUp

Version:        1.4

Date :          12/16/2026

Compatibility:  SketchUp 2017+

Description :   Adds a menu item under Help that shows SketchUp news from blogs, 
                discussions, and Twitter.

History:        1.0 (3/13/2013):
                - first version
                1.1 (5/10/2013):
                - reorganized folders
                1.2 (12/12/2015):
                - Code cleanup
                - Fixed loader code
                - Implemented new dialog for 2017
                1.3 (2/29/2020):
                - Instance var for dialog (SU 2020 compatibility)
                1.4 (12/16/2026):
                - Dropped WebDialog fallback (SU 2017+ HtmlDialog only)
                - Added single-instance dialog reuse and HTTPS URLs
                - Updated Help submenu with Help and Support links
                - Updated loader path for .rbe/.rbs compatibility
                - Renamed extension to "News Viewer for SketchUp"
                

=end


# ========================


require 'sketchup.rb'
require 'extensions.rb'


# ========================


module AS_Extensions

  module AS_SketchupNews
  
    @extversion           = "1.4"
    @exttitle             = "News Viewer for SketchUp"
    @extname              = "as_sketchupnews"
    
    @extdir = File.dirname(__FILE__).dup
    @extdir.force_encoding('UTF-8') if @extdir.respond_to?(:force_encoding)

    loader = File.join(@extdir, @extname, @extname)
   
    extension             = SketchupExtension.new( @exttitle , loader )
    extension.copyright   = "Copyright 2013-#{Time.now.year} Alexander C. Schreyer"
    extension.creator     = "Alexander C. Schreyer, www.alexschreyer.net"
    extension.version     = @extversion
    extension.description = "Adds a menu item under Help that shows SketchUp news from blogs, discussions, and Twitter."
    
    Sketchup.register_extension( extension , true )
         
  end  # module AS_SketchupNews
  
end  # module AS_Extensions


# ========================
