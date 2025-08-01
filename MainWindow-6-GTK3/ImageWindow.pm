package ImageWindow;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkWindow"><property name="can_focus">False</property><child><object class="GtkBox"><property name="visible">True</property><property name="can_focus">False</property><property name="orientation">vertical</property><child><object class="GtkImage"><property name="visible">True</property><property name="can_focus">False</property><property name="stock">gtk-missing-image</property></object><packing><property name="expand">False</property><property name="fill">True</property><property name="position">0</property></packing></child></object></child><child type="titlebar"><placeholder/></child></object></interface>
';

return($GladeXMLObject);
}
1;
