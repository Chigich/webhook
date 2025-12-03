CC = gcc
CFLAGS = -Wall -Wextra -std=c11

# Output executable name
TARGET = program

# Object files
OBJS = main.o big.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

big.o: big.c
	$(CC) $(CFLAGS) -c big.c

clean:
	rm -f $(TARGET) $(OBJS)

