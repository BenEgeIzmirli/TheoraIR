build:
	/usr/bin/gcc ./ogg_to_oir.c ./tools.c -o ogg_to_oir
	/usr/bin/gcc ./oir_to_ogg.c ./tools.c -o oir_to_ogg
	/usr/bin/gcc ./fix_checksums.c ./tools.c -o fix_checksums

clean:
	rm ogg_to_oir
	rm oir_to_ogg
	rm fix_checksums
