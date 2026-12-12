use strict; use warnings; use Test::More tests => 2;
open my $fh, '>', 'uiddup-test.passwd' or die $!; print {$fh} "alice:x:1000:1000::/home/alice:/bin/sh\nbob:x:1000:1000::/home/bob:/bin/sh\n"; close $fh;
my $out = `perl uiddup.pl uiddup-test.passwd`; is($? >> 8, 1, 'duplicate fails'); like($out, qr/duplicate uid 1000: alice,bob/, 'users'); unlink 'uiddup-test.passwd';
