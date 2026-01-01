all: rtp.c
	clang rtp.c -framework IOKit -o rtprobe

clean:
	@rm rtprobe
