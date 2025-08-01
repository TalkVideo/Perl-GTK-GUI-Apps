package HelpAbout;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkAboutDialog" id="HelpAbout"><property name="can_focus">False</property><property name="border_width">5</property><property name="role">About This Program.</property><property name="window_position">center-always</property><property name="destroy_with_parent">True</property><property name="type_hint">normal</property><property name="startup_id">999999</property><property name="program_name">This Program</property><property name="version">%VERSION%</property><property name="copyright" translatable="yes">CopyRight 2017 and Beyond BallCam Technologies Incorporated.</property><property name="comments" translatable="yes">If you have any comments.</property><property name="website">http://BallCam.com</property><property name="website_label" translatable="yes">BallCam.com
</property><property name="license" translatable="yes">%LICENSE%</property><property name="authors">Lots Of People.</property><property name="documenters">Lots Of Other People.</property><property name="translator_credits" translatable="yes">You, me. and Them.</property><property name="artists">Lots</property><property name="logo_icon_name">image-missing</property><property name="wrap_license">True</property><child internal-child="vbox"><object class="GtkBox" id="dialog-vbox1"><property name="visible">True</property><property name="can_focus">False</property><property name="orientation">vertical</property><property name="spacing">2</property><child internal-child="action_area"><object class="GtkButtonBox" id="dialog-action_area1"><property name="visible">True</property><property name="can_focus">False</property><property name="layout_style">end</property></object><packing><property name="expand">False</property><property name="fill">False</property><property name="pack_type">end</property><property name="position">0</property></packing></child><child><placeholder/></child></object></child><child><placeholder/></child></object></interface>
';

return($GladeXMLObject);
}
1;
