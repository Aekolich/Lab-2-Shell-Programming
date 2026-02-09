CC = gcc
CFLAGS = -Wall -g

# Target for the final executable
lab2_prog: main.o isEven.o isOdd.o
	$(CC) $(CFLAGS) -o lab2_prog main.o isEven.o isOdd.o

# Rules for object files
main.o: main.c isEven.h isOdd.h
	$(CC) $(CFLAGS) -c main.c

isEven.o: isEven.c isEven.h
	$(CC) $(CFLAGS) -c isEven.c

isOdd.o: isOdd.c isOdd.h
	$(CC) $(CFLAGS) -c isOdd.c

# Clean rule (Requirement)
clean:
	rm -f *.o lab2_prog