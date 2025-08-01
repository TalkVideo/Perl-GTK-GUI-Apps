#!/usr/bin/perl

$main::StartDir = `pwd 2> /dev/null`;
# chdir("/Users/BallCam/Desktop/Perl-Glade");

BEGIN {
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
use Data::Dumper;
print(Dumper($STARTUP_ENV));
$main::framed = undef;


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


use strict;
use warnings;
use English;
use Glib qw{ TRUE FALSE };
use Gtk2 '-init';
use XML::Simple;
use XML::SAX::Expat;

my $builder = Gtk2::Builder->new();

Main();


sub Main
{
	# get a new builder object
# my $builder = Gtk2::Builder->new();

	use MainWindow;
	my $string = MainWindow::MainWindow();

	my $xmlSimple = XML::Simple->new(KeepRoot => 1, KeyAttr => 1, ForceArray => 0);
	my $hash = $xmlSimple->XMLin($string);
	print(Dumper($hash));

	# load the Gtk File from GLADE
	$builder->add_from_string($string);

	# create the main window
	my $MainWindow = $builder->get_object( "MainWindow" ) or die "Error while creating Main Window";

	# connect the event handlers    
	$builder->connect_signals($MainWindow);
	$MainWindow->show_all();
#$builder = undef;
	
	Gtk2->main();

	exit;
}

sub MainNotebook
{
	my ($self, $user_data) = @_;
	print(Dumper(@_));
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
	my ($ImageMenuItem, $Window) = @_;

	if (defined($main::OpenFileChooser))
	{
		$main::OpenFileChooser->destroy;
	}

	use FileOpenSave;
	my $string = FileOpenSave::FileOpenSave();

# my $builder = Gtk2::Builder->new();

	# load the Gtk File from GLADE
	$builder->add_from_string($string) or die "Error loading GLADE";

	# create the widget window
	my $FileOpenSave = $builder->get_object("FileOpenSave") or die "Error while creating Window";
	$builder->connect_signals($FileOpenSave);

	my $foo = $FileOpenSave->set_current_folder("/Users/BallCam");
	print(Dumper($foo));

	$foo = $FileOpenSave->select_all();
	print(Dumper($foo));

	$FileOpenSave->show_all();
	$builder = undef;
	
	$main::OpenFileChooser = $FileOpenSave;

	my $Parent = $Window->get_title;
}

sub MessageDialog
{
	my ($self, $user_data) = @_;
	print(Dumper(@_));

	use MessageDialog;
	my $string = MessageDialog::MessageDialog;

# my $builder = Gtk2::Builder->new();

	# load the Gtk File from GLADE
	$builder->add_from_string($string) or warn "Error loading GLADE";

	# create the widget window
	my $MessageDialog = $builder->get_object("MessageDialog") or warn "Error while creating Window";
	$builder->connect_signals($MessageDialog);

	my $response = '';
	while ( ($response ne 'cancel') && ($response ne 'delete-event') )
	{
		$response = $MessageDialog->run;
		print(Dumper($response));
		# $MessageDialog->destroy;
		last;
	}
	$MessageDialog->destroy;

	# $MessageDialog->show_all();
	$builder = undef;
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

	use HelpAbout;
	my $string = HelpAbout::HelpAbout;

# my $builder = Gtk2::Builder->new();

	# load the Gtk File from GLADE
	$builder->add_from_string($string) or warn "Error loading GLADE";

	# create the widget window
	my $HelpAbout = $builder->get_object("HelpAbout") or warn "Error while creating Window";
	$builder->connect_signals($HelpAbout);

	my $response = '';
	while ( ($response ne 'cancel') && ($response ne 'delete-event') )
	{
		$response = $HelpAbout->run;
		print(Dumper($response));
		# $HelpAbout->destroy;
		last;
	}
	$HelpAbout->destroy;

	# $HelpAbout->show_all();
	$builder = undef;
}

sub Identify
{

	if (defined($main::framed))
	{
		return();
	}

	print(Dumper(@_));
	my ($frame, $event, $window) = @_;

#	my $builder = Gtk2::Builder->new();
# $builder->get_object($frame);

	my $label = Gtk2::Label->new();
	my $label2 = Gtk2::Label->new();
	my $label3 = Gtk2::Label->new();

	$label->set_text("foo");
	$label2->set_text("foo2");
	$label3->set_text("foo3");

	$frame->add($label);
	$frame->add($label2);
	$frame->add($label3);
	$frame->show;
	$label->show;
	$label2->show;
	$label3->show;

	$main::framed = 1;

}

sub AddNotebook
{
	print(Dumper(@_));
	my ($vbox, $event, $parent) = @_;

	if (defined($main::notebooked))
	{
		return();
	}

	my $notebook = Gtk2::Notebook->new();

	# my $result = $notebook->append_page ($vbox, "foo");

	use Page1Window;
	my $string = Page1Window::Page1Window;

	my $xmlSimple = XML::Simple->new(KeepRoot => 1, KeyAttr => 1, ForceArray => 0);
	my $hash = $xmlSimple->XMLin($string);
	print(Dumper($hash));


	# Let's append a bunch of pages to the notebook
	for my $i ( 0..3 )
	{
		my $bufferf = "Append Frame " . ( $i + 1 );
		my $bufferl = "Page " . ( $i + 1 );

		$builder->add_from_string($string) or warn "Error loading GLADE";
		my $image = $builder->get_object("Page1VBox1") or warn "Error while creating Window";

		my $frame = new Gtk2::Frame( $bufferf );
		$frame->add($image);
		$image->show;
		$frame->show();

		# my $label = new Gtk2::Label( $bufferf );
		# $frame->add( $label );
		# $label->show();

		my $label = new Gtk2::Label( $bufferl );
		$notebook->append_page( $frame, $label );
	}

	use ListViewWindow2;
	$string = ListViewWindow2::ListViewWindow2;

	$builder->add_from_string($string) or warn "Error loading GLADE";
	my $image = $builder->get_object("ListViewWindow2VBox1") or warn "Error while creating Window";

	my $frame = new Gtk2::Frame("XXXXX");
	$frame->add($image);
	$image->show;
	$frame->show();

	my $label = new Gtk2::Label("YYYY");
	$notebook->append_page( $frame, $label );

	$vbox->add($notebook);
	$notebook->show;
	$main::notebooked = 1;

}


sub MainWindow_destroy
{
	exit;
}
