BEGIN 
{
	use strict;
	use warnings;
	use Glib qw{ TRUE FALSE };
	use Gtk3 '-init';
	our $STARTUP_CWD = `pwd 2> /dev/null`;
	our $STARTUP_INC = \%INC;
	our $STARTUP_ENV = \%ENV;
	our $STARTUP_TTY = `tty 2> /dev/null`;
	our $STARTUP_PID = $$;
	our $STARTUP_UID = $<;
	our $STARTUP_GID = $(;
	our $STARTUP_EUID = $>;
	our $PROGRAM_NAME = $);
}

use English;
use XML::Simple;
use XML::SAX::Expat;
use Data::Dumper;

use MainWindow;
use FileOpenSave;
use MessageDialog;
use HelpAbout;
use Page1Window;
use ListViewWindow2;
use Dialog;
use GenericWindow;
use Notebook1;
use ImageFrame1;
use ListStore1;

# $main::StartDir = `pwd 2> /dev/null`;
# print(Dumper($STARTUP_ENV));
# $main::framed = undef;


my $stuff ='
$? $CHILD_ERROR
$! $OS_ERROR or $ERRNO
$@ $EVAL_ERROR
$$ $PROCESS_ID or $PID
$< $REAL_USER_ID or $UID
$> $EFFECTIVE_USER_ID or $EUID
$( $REAL_GROUP_ID or $GID
$) $EFFECTIVE_GROUP_ID or $EGID
$0 $PROGRAM_NAME';




Main();


sub Main
{
	my $string = MainWindow->new();
	my $builder = Gtk3::Builder->new();

	# my $xmlSimple = XML::Simple->new(KeepRoot => 1, KeyAttr => 1, ForceArray => 0);
	# my $hash = $xmlSimple->XMLin($string);
	# print(Dumper($hash));
	# exit;

	# Build The UI From XML Returned By The Perl Module.
	$builder->add_from_string($string);

	# Create The Main Window By Name Stored In Glade File.
	$main::MainWindow = $builder->get_object( "MainWindow" ) or die "Error while creating Main Window";

	# connect the event handlers defined in glade file   
	$builder->connect_signals($main::MainWindow);
	# $MainWindow->maximize();
	# $MainWindow->show_all();
	$main::MainWindow->show();
	# $MainWindow->present();
	# $MainWindow->set_keep_above('1');
	# $MainWindow->set_keep_above('0');
	
	Gtk3->main();

	exit;
}

sub MainNotebook
{
	my ($self, $user_data) = @_;
}

sub Dialog1
{

}

sub FileOpenSaveOK
{
	my ($button, $chooser) = @_;
	print(Dumper(@_));

	my $foo = $chooser->get_current_folder();
	print(Dumper($foo));
	$foo = $chooser->get_filenames;
	print(Dumper($foo));
	$chooser->destroy();
}

sub FileOpenSaveCancel
{
	my ($button, $chooser) = @_;
	print(Dumper(@_));

	$chooser->destroy();
}

sub FileOpenSave
{
	# print(Dumper(@_));
	my ($ImageMenuItem, $ParentWindow) = @_;

	my $builder = Gtk3::Builder->new();

	if (defined($main::OpenFileChooser))
	{
		$main::OpenFileChooser->destroy;
	}

	my $string = FileOpenSave->new();

	$builder->add_from_string($string) or die "Error loading GLADE";

	my $FileOpenSave = $builder->get_object("FileOpenSave") or die "Error while creating Window";
	$builder->connect_signals($FileOpenSave);

	my $pwd = `pwd`;
	my $retval = $FileOpenSave->set_current_folder($pwd);
	print(Dumper($retval));

	$retval = $FileOpenSave->select_all();
	print(Dumper($retval));

	$FileOpenSave->show();
}

sub MessageDialog
{
	print(Dumper(@_));
	my ($Button, $ParentWindow) = @_;

	my $string = MessageDialog->new();
	my $builder = Gtk3::Builder->new();

	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $xmlSimple = XML::Simple->new(KeepRoot => 1, KeyAttr => 1, ForceArray => 0);
	my $hash = $xmlSimple->XMLin($string);

	my $MessageDialog = $builder->get_object("MessageDialog") or warn "Error while creating Window";
	$builder->connect_signals($MessageDialog);
	$MessageDialog->set_transient_for($ParentWindow);
	# $MessageDialog->set_modal(1);
	$MessageDialog->set_title('foo');

	my $date = `date`;
	$MessageDialog->set_property('text' => $date);

	my $response = '';
	while ( ($response ne 'cancel') && ($response ne 'delete-event') )
	{
		$response = $MessageDialog->run;
		print(Dumper($response));
		last;
	}
	$MessageDialog->destroy;
}

sub MessageDialogOK
{
	my ($self, $user_data) = @_;
	print(Dumper(@_));
}

sub MessageDialogCancel
{
	my ($self, $user_data) = @_;
	print(Dumper(@_));
}

sub HelpAbout
{
	my ($self, $user_data) = @_;
	print(Dumper(@_));

	my $string = HelpAbout->new();

	my $builder = Gtk3::Builder->new();

	$builder->add_from_string($string) or warn "Error loading GLADE";

	my $HelpAbout = $builder->get_object("HelpAbout") or warn "Error while creating Window";
	$builder->connect_signals($HelpAbout);

	my $response = '';
	while ( ($response ne 'cancel') && ($response ne 'delete-event') )
	{
		$response = $HelpAbout->run;
		print(Dumper($response));
		last;
	}
	$HelpAbout->destroy;
}


sub AddNotebook
{
	# print(Dumper(@_));
	# print(Dumper( (caller(2))[3] ));
	my ($MenuItem, $ParentWindow) = @_;

	my $builder = Gtk3::Builder->new();

	my $string = Notebook1->new();

	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $notebook = $builder->get_object("Notebook1") or warn "Error while creating Window";

	my $gtkbox =  $main::MainWindow->get_child();

	my $notebookcontainer = undef;
	foreach my $child ($gtkbox->get_children())
	{
		my $label = $child->get_label();
		# print(Dumper($label));

		if ($label eq "frame2")
		{
			$child->set_label("NoteBooks");
			$notebookcontainer = $child;
			last;
			# $child->get_child->destroy();
			# $child->add($notebook);
			# $notebook->show;
		}
		if ($label eq "NoteBooks")
		{
			return;
		}
	}

	$notebookcontainer->get_child->destroy();
	$notebookcontainer->add($notebook);

	for my $i ( 0..5 )
	{
		my $framelabel = "Frame " . $i;
		my $pagelabel = "Page " . $i;

		my $frame = new Gtk3::Frame($framelabel);

		my $label = new Gtk3::Label($pagelabel);
		# $label->set_markup('<a href="http://example.com">foo</a>');

		my $evbox = new Gtk3::EventBox;
		# $evbox->add($label);

		$notebook->append_page($frame, $label);

		my $page = $notebook->get_nth_page($i);
		# $page->add($evbox);
		# print(Dumper($page));
		
		$label->signal_connect('activate-current-link' => sub {exit;} );

		$frame->show();
		$label->show();
		$evbox->show;

		# my $num = $notebook->page_num($frame); 
		# print("$num\n");
	}
	$notebook->signal_connect('switch-page' => \&AddImageToNoteBookFrame);
	$notebook->show;
	# my $page = $notebook->get_current_page($frame);
}

sub MainWindow_show
{
}

sub MainWindow_destroy
{
	exit;
}


sub Dialog_show
{
	print(Dumper(@_));
	my ($button, $window) = @_;

	my $string = Dialog->new();

	# my $xmlSimple = XML::Simple->new(KeepRoot => 1, KeyAttr => 1, ForceArray => 0);
	# my $hash = $xmlSimple->XMLin($string);
	# print(Dumper($hash));

	my $builder = Gtk3::Builder->new();

	# load the Gtk File from GLADE
	$builder->add_from_string($string) or warn "Error loading GLADE";

	# create the widget window
	my $Dialog = $builder->get_object("Dialog") or warn "Error while creating Window";
	$builder->connect_signals($Dialog);

	$Dialog->set_transient_for($window);
	# $Dialog->set_modal(1);
	$Dialog->set_title('OK/Cancel');

	my $response = '';
	while ( ($response ne 'cancel') && ($response ne 'delete-event') )
	{
		$response = $Dialog->run;
		print(Dumper($response));
		last;
	}
	$Dialog->destroy;
}


sub WindowToggled
{
	if ($main::the_window)
	{
		$main::the_window->destroy;
		$main::the_window = undef;
		return;
	}

	print(Dumper(@_));
	my ($ToggleButton, $ParentWindow) = @_;

	my $string = GenericWindow->new();
	my $builder = Gtk3::Builder->new();
	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $GenericWindow = $builder->get_object("GenericWindow") or warn "Error while creating Window";
	$builder->connect_signals($GenericWindow);
	$GenericWindow->show();

	$main::the_window = $GenericWindow->get_window();
}

sub AddImageToNoteBookFrame
{
	print(Dumper(@_));
	my ($Notebook, $Frame, $Page) = @_;

	my $gtkbox =  $main::MainWindow->get_child();
	my $string = ImageFrame1->new();

	my $builder = Gtk3::Builder->new();
	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $image = $builder->get_object("ImageFrame") or warn "Error while creating Window";


	my $pixbuf = Gtk3::Gdk::Pixbuf->new_from_file('image.jpg');

	$image->set_property('pixbuf' => $pixbuf);

	my $notebook = undef;
	foreach my $child ($gtkbox->get_children())
	{
		my $label = $child->get_label();
		print(Dumper($label));

		if ($label eq "frame2")
		{
			$notebook = $child->get_child();
			last;
		}
	}

	my $page = $Notebook->get_nth_page($Page);
	print(Dumper($page));
	# $page->hide;


	$string = ListStore1->new();
	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $store = $builder->get_object("TreeStore1") or warn "Error while creating Window";
	my $view = $builder->get_object("TreeView1") or warn "Error while creating Window";

	if ( $page->get_child )
	{
		$page->get_child->destroy();
	}
	$view->show();
	$page->add($view);
	$page->show;

	if ( !($page->get_child) )
	{
		# $page->get_child->destroy();
		$page->add($image);
	}


}
