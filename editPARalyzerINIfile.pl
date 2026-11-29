
( $iniFile, $outputDirectory, $inputFile ) = @ARGV;

open(USRFL, "<", $iniFile) or die "Can't open $iniFile\n";
while(<USRFL>) {
	if( not /^[BOWTIE_FILE|OUTPUT]/ && length($_) > 0 ) {
		print $_;
	}
}
close USRFL;

print "\n";
print "SAM_FILE=$outputDirectory"."bowtie/$inputFile\.sam=COLLAPSED\n\n";
print "OUTPUT_DISTRIBUTIONS_FILE=$outputDirectory"."PARalyzer/$inputFile.distribution\n";
print "OUTPUT_GROUPS_FILE=$outputDirectory"."PARalyzer/$inputFile.groups\n";
print "OUTPUT_CLUSTERS_FILE=$outputDirectory"."PARalyzer/$inputFile.clusters\n";
print "OUTPUT_READS_FILE=$outputDirectory"."PARalyzer/$inputFile\_PARalyzer_Utilized.sam\n\n";

