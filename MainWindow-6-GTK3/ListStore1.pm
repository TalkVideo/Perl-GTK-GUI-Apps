package ListStore1;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkTreeStore" id="TreeStore1"><columns><!-- column-name ID --><column type="gint"/><!-- column-name Item --><column type="gchararray"/><!-- column-name Date --><column type="gchararray"/></columns></object><object class="GtkTreeView" id="TreeView1"><property name="visible">True</property><property name="can_focus">True</property><property name="model">TreeStore1</property><child internal-child="selection"><object class="GtkTreeSelection"/></child></object></interface>
';

return($GladeXMLObject);
}
1;
