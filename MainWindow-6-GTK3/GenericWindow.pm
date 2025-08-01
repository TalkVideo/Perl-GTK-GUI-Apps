package GenericWindow;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkWindow" id="GenericWindow"><property name="can_focus">False</property><property name="window_position">center</property><property name="type_hint">splashscreen</property><property name="gravity">center</property><child><placeholder/></child><child><placeholder/></child></object></interface>
';

return($GladeXMLObject);
}
1;
