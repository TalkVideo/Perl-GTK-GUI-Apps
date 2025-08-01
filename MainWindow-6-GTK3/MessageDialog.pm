package MessageDialog;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkMessageDialog" id="MessageDialog"><property name="can_focus">False</property><property name="border_width">5</property><property name="type_hint">normal</property><property name="skip_taskbar_hint">True</property><property name="buttons">ok-cancel</property><property name="text" translatable="yes">Welcome To This Application

It Should Work For You. -- Now</property><property name="use_markup">True</property><property name="secondary_use_markup">True</property><child internal-child="vbox"><object class="GtkBox" id="dialog-vbox1"><property name="visible">True</property><property name="can_focus">False</property><property name="orientation">vertical</property><property name="spacing">2</property><child internal-child="action_area"><object class="GtkButtonBox" id="dialog-action_area1"><property name="visible">True</property><property name="can_focus">False</property><property name="layout_style">center</property></object><packing><property name="expand">False</property><property name="fill">False</property><property name="pack_type">end</property><property name="position">0</property></packing></child></object></child><child><placeholder/></child></object></interface>
';

return($GladeXMLObject);
}
1;
