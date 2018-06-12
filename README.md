# TheoraIR

The Ogg container format is intrinsically immune to fuzzing, due to:
- checksum validation of all ogg pages prevents bitflipping
- each ogg page can hold multiple data frames laid back-to-back, but it is prohibitively difficult to identify the start of an Ogg Theora data frame given just the binary data contained within a single ogg page. This prevents any fuzzing techniques that modify the length of a data frame.

To address this, I've created an experimental new Ogg Theora container format, which I've called Theora Intermediate Representation, or TheoraIR. This format abstracts away from the validation constraints imposed by the Ogg container format, and simply holds a number of raw Theora data frames and associated Ogg metadata in an easy-to-parse format. This allows coverage-guided fuzzers to modify the Theora datastream at will without causing Ogg validation failures which confuse genetic algorithms and decrease coverage.

To hit the ground running, you can use the back\_forth.sh script. It is used by supplying it a single OGV file. It will convert this Ogg Theora file to TheoraIR and place that file in /tmp/out.tir. It will then convert that TheoraIR file back to OGV and place the new OGV file in /tmp/out.ogv.

## fix_checksums
This is a program that takes an ogg file, and fixes all of its checksum values. I made this because when fuzzing, the coverage is very very lame if you don't fix the checksums, as any change goes down the "invalid checksum" path. This currently needs to be updated to support files with more than 16 ogg pages.

## ogv_to_theoraIR
This converts an OGV file into what I have called Theora Intermediate Representation format, or TIR. This is a very simple file format: each section of the file is declared using an all-caps word surrounded by single underscores. That is followed immediately by the data in the section, until the next section header is detected. Currently the supported section headers are:
- **\_GSKIP\_**
  - the number of frames to skip before starting to set and increment the granule number. The first GSKIP number of ogg pages will have a granule position value set to zero.
- **\_GSTART\_**
  - the initial value of the granule at the first frame where the granule is nonzero. The granule value is specified in terms of what the granule number *will be* at the end of the current ogg page for some reason... this is undone, so the number here represents the granule number of the \_GSKIP\_+1 frame.
- **\_OGGS\_**
  - declares the start of a new ogg page. All \_FRAME\_ sections until the next \_OGGS\_ will be put in this ogg page. The byte after this header specifies the byte 6 of the ogg header, which specifies 0x02 if the page is a Beginning Of Stream, 0x00 if the page is a continuation of previous pages, and 0x04 if it is an End Of Stream.
- **\_SERIAL\_**
  - the serial number to use for this page
- **\_FRAME\_**
  - the content of a single frame's data

The output TIR file is placed in /tmp/out.tir.

## theoraIR_to_ogv
This converts from TIR representation back to OGV format.
Note that currently this puts each frame into its own ogg page,
support for specifying frames that should be grouped into
a single ogg page will be added if necessary, and will probably
be indicated with a _PAGE_ TIR header.

The output OGV file is placed in /tmp/out.ogv.

