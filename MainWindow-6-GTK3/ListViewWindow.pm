package ListViewWindow;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkWindow"><property name="can_focus">False</property><child><object class="GtkImage" id="Image1"><property name="visible">True</property><property name="can_focus">False</property><property name="stock">gtk-missing-image</property></object></child><child type="titlebar"><placeholder/></child></object><object class="GtkListStore" id="liststore1"><columns><!-- column-name Column1 --><column type="gint"/></columns><data><row><col id="0">1</col></row></data></object></interface>
';

return($GladeXMLObject);
}
1;
