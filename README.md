# fortran-redis

A collection of Fortran 2018 ISO C binding interfaces to the high-level Redis
client library [Hiredis](https://github.com/redis/hiredis).

## Build Instructions

Install Hiredis with development headers. On FreeBSD, run:

```
# pkg install databases/hiredis
```

### Make

Execute the Makefile:

```
$ make
```

Install the library and the module files to `/opt`:

```
$ make install PREFIX=/opt
```

Link your programs against `/opt/lib/libfortran-redis.a` and `-lhiredis`. Make
sure to pass the path to the _fortran-redis_ module files, for instance, with
argument `-I/opt/include/fortran-redis`.

Examples are provided in directory `examples/`:

```
$ make examples
```

### Fortran Package Manager

Run FPM to build the library:

```
$ fpm build --profile release
```

You can add *fortran-redis* as a dependency to your `fpm.toml`:

```toml
[dependencies]
fortran-redis = { git = "https://github.com/interkosmos/fortran-redis.git" }
```

## Licence

ISC
