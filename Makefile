build:
	/usr/bin/gcc ./ogv_to_tir.c ./tools.c -o ogv_to_tir
	/usr/bin/gcc ./tir_to_ogv.c ./tools.c -o tir_to_ogv
	/usr/bin/gcc ./fix_checksums.c ./tools.c -o fix_checksums

clean:
	rm ogv_to_tir
	rm tir_to_ogv
	rm fix_checksums
