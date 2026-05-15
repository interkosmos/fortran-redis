.POSIX:

PREFIX = /usr/local

CC   = gcc
FC   = gfortran
AR   = ar
RM   = /bin/rm
MAKE = make
FORD = ford

DEBUG   = -g -O0 -Wall -std=f2018 -fmax-errors=1
RELEASE = -O2
CFLAGS  = $(RELEASE)
FFLAGS  = $(RELEASE)
ARFLAGS = rcs
LDFLAGS = -L$(PREFIX)/lib
LDLIBS  = -lhiredis
INCDIR  = $(PREFIX)/include/libfortran-redis
LIBDIR  = $(PREFIX)/lib
TARGET  = libfortran-redis.a

SRC = src/redis.f90 src/redis_macro.c src/redis_util.F90
OBJ = redis.o redis_macro.o redis_util.o

.PHONY: all clean doc examples install

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Libraries
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
all: $(TARGET)

$(TARGET): $(SRC)
	$(MAKE) redis_macro.o
	$(MAKE) redis_util.o
	$(MAKE) redis.o
	$(AR) $(ARFLAGS) $(TARGET) $(OBJ)

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Object Files
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
redis.o: src/redis.f90
	$(FC) $(FFLAGS) -c src/redis.f90

redis_macro.o: src/redis_macro.c
	$(CC) $(CFLAGS) -c src/redis_macro.c

redis_util.o: src/redis_util.F90
	$(FC) $(FFLAGS) -c src/redis_util.F90

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Examples
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
examples: $(TARGET) xadd xread

xadd: examples/xadd.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o xadd examples/xadd.f90 $(TARGET) $(LDLIBS)

xread: examples/xread.f90
	$(FC) $(FFLAGS) $(LDFLAGS) -o xread examples/xread.f90 $(TARGET) $(LDLIBS)

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Documentation
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
doc:
	$(FORD) ford.md

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Installation
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
install: $(TARGET)
	@echo "--- Installing $(TARGET) to $(LIBDIR)/ ..."
	install -d $(LIBDIR)
	install -m 644 $(TARGET) $(LIBDIR)/
	@echo "--- Installing module files to $(INCDIR)/ ..."
	install -d $(INCDIR)
	install -m 644 redis.mod $(INCDIR)/
	install -m 644 redis_util.mod $(INCDIR)/

# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# Cleaning
# ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
clean:
	$(RM) -rf doc
	$(RM) -rf *.mod
	$(RM) -rf *.o
	$(RM) -rf $(TARGET)
	$(RM) -rf xadd
	$(RM) -rf xread
