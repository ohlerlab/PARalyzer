while(<STDIN>) {
	chomp $_;
	if( not /^\@/ ) {
		my @line = split(/\t/, $_);
		my $start = $line[3];
		my $end = $start + length($line[9]) - 1;
		print "$line[2],";
		my $mmString = "";
		if( /MD\:\Z\:(\S+)/ ) { $mmString = $1; }
		if( $line[1] == 256 || $line[1] == 0 ) { 
			print "+";
			while( $mmString = /\^/g ) { $end++; }
		} else { 
			print "-"; 
			while( $mmString = /\^/g ) { $start--; }
		}
		print ",$start,$end,$line[0]\n";
	}
}
close STDIN;
