use strict;
use warnings;
use threads;
use IO::Socket;
use Data::Dumper;


my $SERVER_PORT = 8080;

my $listen = IO::Socket::INET->new( LocalPort => $SERVER_PORT, ReuseAddr => 1, Listen => 10);

while (my $socket = $listen->accept) 
{
    async(\&handle_connection, $socket)->detach;
}


sub handle_connection
{
    my $socket = shift;
    my $output = shift || $socket;
    my $exit = 0;

    while (<$socket>)
   	{
        # work with $_,
        # print to $output
        # set $exit to true when connection is done

		print($_);
		print($output "foo\n");

		if( $_ =~ m/exit/i)
		{
			$exit = 'TRUE';;
		}
        last if $exit;
    }
}

