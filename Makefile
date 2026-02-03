CC=gcc
CFLAGS = -Wall -DBSD -DNDEBUG
TARGET = flip

all: $(TARGET)

$(TARGET): flip.o getopt.o
	$(CC) $(CFLAGS) -o $@ flip.o getopt.o

flip.o: flip.c flip.h
	$(CC) $(CFLAGS) -c $*.c

getopt.o: getopt.c flip.h
	$(CC) $(CFLAGS) -c $*.c

flip.man:
	nroff -man flip.1 > flip.man

clean:
	rm -rf *.o $(TARGET) *.man