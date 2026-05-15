/* redis_macro.c */
#include <sys/time.h>
#include <stdint.h>

#include <hiredis/hiredis.h>

#ifdef __cplusplus
extern "C" {
#endif

void         *redisCommand_(void *, const char *);
redisContext *redisConnectUnixWithTimeout_(const char *, int64_t, int64_t);
redisContext *redisConnectWithTimeout_(const char *, int, int64_t, int64_t);
int           redisGetError_(void *);
char         *redisGetErrorStr_(void *);
int           redisSetTimeout_(void *, int64_t, int64_t);

void *redisCommand_(void *c, const char *arg)
{
    return redisCommand((redisContext *) c, arg);
}

redisContext *redisConnectUnixWithTimeout_(const char *path, int64_t sec, int64_t usec)
{
    struct timeval tv;
    tv.tv_sec  = (time_t) sec;
    tv.tv_usec = (suseconds_t) usec;
    return redisConnectUnixWithTimeout(path, tv);
}

redisContext *redisConnectWithTimeout_(const char *ip, int port, int64_t sec, int64_t usec)
{
    struct timeval tv;
    tv.tv_sec  = (time_t) sec;
    tv.tv_usec = (suseconds_t) usec;
    return redisConnectWithTimeout(ip, port, tv);
}

int redisGetError_(void *c)
{
    if (!c) return REDIS_ERR;
    return ((redisContext *) c)->err;
}

char *redisGetErrorStr_(void *c)
{
    if (!c) return NULL;
    return ((redisContext *) c)->errstr;
}

int redisSetTimeout_(void *c, int64_t sec, int64_t usec)
{
    struct timeval tv;
    tv.tv_sec  = (time_t) sec;
    tv.tv_usec = (suseconds_t) usec;
    return redisSetTimeout((redisContext *) c, tv);
}

#ifdef __cplusplus
}
#endif
