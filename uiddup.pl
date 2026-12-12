use strict; use warnings;
my $path = shift @ARGV // die "usage: perl uiddup.pl <passwd>\n"; open my $fh, '<', $path or die "$path: $!\n"; my %users;
while (my $line = <$fh>) { chomp $line; my ($name, undef, $uid) = split /:/, $line; next unless defined $uid && $uid =~ /^\d+$/; push @{$users{$uid}}, $name; }
my $bad = 0; for my $uid (sort {$a <=> $b} keys %users) { next unless @{$users{$uid}} > 1; print "duplicate uid $uid: ", join(',', @{$users{$uid}}), "\n"; $bad = 1; } exit $bad;
