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


my $builder = Gtk2::Builder->new();
Main();


sub Main
{
	# get a new builder object
	# my $builder = Gtk2::Builder->new();

	use MainWindow;
	my $string = MainWindow::MainWindow();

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
	my ($object, $event, $mainwindow) = @_;

	# my $builder = Gtk2::Builder->new();
	# $builder->get_object($frame);

	my $label = Gtk2::Label->new();

	$label->set_text("foo");

	# $frame->add($label);
	# $frame->show;
	# $label->show;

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

	# Let's append a bunch of pages to the notebook
	for my $i ( 0..1 )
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

sub AddTreeView
{
	print(Dumper(@_));
	my ($object, $event, $mainwindow) = @_;

	my $viewport = $object;

	#this is one of the provided base Gtk2::TreeModel classes.
	my $treestore = Gtk2::TreeStore->new(qw/Glib::Int Glib::String Glib::Int/);
	$treestore = $builder->get_object("treestore1") or warn "Error while creating Window";

    my $iter = $treestore->append(undef);
	$treestore->set ($iter,0 => "Parent 1", 1 => 432);

    my $iter_child = $treestore->append($iter);
	$treestore->set ($iter_child, 0 => "Child x_ of Parent 1", 1 => 233);

	my $treeview = Gtk2::TreeView->new($treestore);
	$treeview = $builder->get_object("treeview1") or warn "Error while creating Window";

	my $column = Gtk2::TreeViewColumn->new();
	$column->set_title ("Clicke to sort");

	my $renderer = Gtk2::CellRendererText->new;

	$column->pack_start ($renderer, FALSE);
	$column->add_attribute($renderer, text => 0);
	$column->set_sort_column_id(0);

	$treeview->append_column($column);
   	$treeview->set_search_column(0);
    $treeview->set_reorderable(TRUE);

	# $viewport->add($treeview);
	$treeview->show_all();

#	$column = $builder->get_object("column1") or warn "Error while creating Window";
# $column->set_title ("Click to sort");

#	$treeview->select_all;

	if (defined($main::treeviewin))
	{
		return();
	}

	$main::treeviewin = 1;
}


sub MainWindow_destroy
{
	exit;
}
