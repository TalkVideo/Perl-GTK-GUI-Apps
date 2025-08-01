use strict;
use warnings;
use Thread;
use Data::Dumper;

my $arg1 = 1;
my $arg2 ="Word";

my $t = Thread->new( \&func, $arg1, $arg2);

sub func
{
	print(Dumper(@_));
	while(1)
	{
		print("\n");
	}

	return(1);
}
