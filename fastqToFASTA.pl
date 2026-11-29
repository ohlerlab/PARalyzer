
( $infile, $outfile ) = @ARGV;

open(USRFL, "<", $infile) or die "Can't open $infile\n";
open(USRFLW, ">", $outfile) or die "Can't open $outfile\n";
while(<USRFL>) {
	chomp $_;
	if( /^\@HWUSI/ ) { $ac = substr($_, 1); $x = 1;}
	elsif( /\w/ && $x == 1 ) {
		if( not /N/ ) { print USRFLW ">$ac\n$_\n"; }
		else { $nCount++; }
		$x = 0;
	}
}
close USRFL;
close USRFLW;

print "$nCount sequences filtered for containing an 'N'\n";


