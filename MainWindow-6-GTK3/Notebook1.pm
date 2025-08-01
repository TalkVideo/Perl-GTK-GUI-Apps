package Notebook1;

use strict;
use warnings;

sub new {

my $GladeXMLObject = '<?xml version="1.0"?>
<!-- Generated with glade 3.20.4 -->
<interface><requires lib="gtk+" version="3.20"/><object class="GtkNotebook" id="Notebook1"><property name="visible">True</property><property name="can_focus">True</property><signal name="change-current-page" handler="AddImageToNoteBookFrame" swapped="no"/><signal name="create-window" handler="AddImageToNoteBookFrame" swapped="no"/><signal name="page-added" handler="AddImageToNoteBookFrame" swapped="no"/><signal name="select-page" handler="AddImageToNoteBookFrame" swapped="no"/><signal name="switch-page" handler="AddImageToNoteBookFrame" swapped="no"/><child><placeholder/></child><child type="tab"><placeholder/></child><child><placeholder/></child><child type="tab"><placeholder/></child><child><placeholder/></child><child type="tab"><placeholder/></child></object></interface>
';

return($GladeXMLObject);
}
1;
