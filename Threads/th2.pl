use strict;
use warnings;
use Data::Dumper;


use threads;
# $thr2 = threads->create('msc', 'mplayer -fs -zoom -display :0.2 ~/VID/VID_19691231_193252.mp4 1> /dev/null 2> /dev/null');
# sleep(1);

my $thr2 = threads->create('msc', 'mplayer -fs -zoom -display :0.2 ~/VID/VID_20180811_181723.mp4 1> /dev/null 2> /dev/null');
sleep(1);
my $thr1 = threads->create('msc', ' ~/KopCam/Source/xscreensaver-5.40-transparent/hacks/phosphor');

print(Dumper($thr2));

my $data->{'foo'} = "words";

# $thr2 = threads->create('proc2', $data);
my $foo = $thr2->join();
print($foo);

if ($foo)
{
	# $thr1->join();
	$thr1->kill(9);
	exit(1);
}


sub msc 
{
  system( @_ );
  return("---...\n");
}

sub proc1
{

}

sub proc2
{

}
