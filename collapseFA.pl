
( $infile ) = @ARGV;

open(USRFL, "<", $infile) or die "can't open $infile\n";
while(<USRFL>) {
	chomp $_;
	if( not /^>/ and /\w/ ) { $count{$_}++; }
}

$counter = 0;
foreach my $seq ( sort descSort(keys(%count)) ) {
	$counter++;
	print ">$counter-$count{$seq}\n$seq\n";
}

sub descSort {
	$count{$b} <=> $count{$a};
}