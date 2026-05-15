! redis.f90
!
! Author:  Philipp Engel
! Licence: ISC
module redis
    !! Auto-generated Fortran 2018 interface bindings and wrapper procedures to
    !! the Hiredis client library.
    use :: redis_util
    implicit none (type, external)
    public

    integer(c_int), parameter, public :: REDIS_OK  = 0
    integer(c_int), parameter, public :: REDIS_ERR = -1

    integer(c_int), parameter, public :: REDIS_ERR_IO       = 1
    integer(c_int), parameter, public :: REDIS_ERR_EOF      = 3
    integer(c_int), parameter, public :: REDIS_ERR_PROTOCOL = 4
    integer(c_int), parameter, public :: REDIS_ERR_OOM      = 5
    integer(c_int), parameter, public :: REDIS_ERR_TIMEOUT  = 6
    integer(c_int), parameter, public :: REDIS_ERR_OTHER    = 2

    integer(c_int), parameter, public :: REDIS_REPLY_STRING  = 1
    integer(c_int), parameter, public :: REDIS_REPLY_ARRAY   = 2
    integer(c_int), parameter, public :: REDIS_REPLY_INTEGER = 3
    integer(c_int), parameter, public :: REDIS_REPLY_NIL     = 4
    integer(c_int), parameter, public :: REDIS_REPLY_STATUS  = 5
    integer(c_int), parameter, public :: REDIS_REPLY_ERROR   = 6
    integer(c_int), parameter, public :: REDIS_REPLY_DOUBLE  = 7
    integer(c_int), parameter, public :: REDIS_REPLY_BOOL    = 8
    integer(c_int), parameter, public :: REDIS_REPLY_MAP     = 9
    integer(c_int), parameter, public :: REDIS_REPLY_SET     = 10
    integer(c_int), parameter, public :: REDIS_REPLY_ATTR    = 11
    integer(c_int), parameter, public :: REDIS_REPLY_PUSH    = 12
    integer(c_int), parameter, public :: REDIS_REPLY_BIGNUM  = 13
    integer(c_int), parameter, public :: REDIS_REPLY_VERB    = 14

    integer(c_int), parameter, public :: REDIS_BLOCK                 = int(z'1')
    integer(c_int), parameter, public :: REDIS_CONNECTED             = int(z'2')
    integer(c_int), parameter, public :: REDIS_DISCONNECTING         = int(z'4')
    integer(c_int), parameter, public :: REDIS_FREEING               = int(z'8')
    integer(c_int), parameter, public :: REDIS_IN_CALLBACK           = int(z'10')
    integer(c_int), parameter, public :: REDIS_SUBSCRIBED            = int(z'20')
    integer(c_int), parameter, public :: REDIS_MONITORING            = int(z'40')
    integer(c_int), parameter, public :: REDIS_REUSEADDR             = int(z'80')
    integer(c_int), parameter, public :: REDIS_SUPPORTS_PUSH         = int(z'100')
    integer(c_int), parameter, public :: REDIS_NO_AUTO_FREE          = int(z'200')
    integer(c_int), parameter, public :: REDIS_NO_AUTO_FREE_REPLIES  = int(z'400')
    integer(c_int), parameter, public :: REDIS_PREFER_IPV4           = int(z'800')
    integer(c_int), parameter, public :: REDIS_PREFER_IPV6           = int(z'1000')

    integer(c_int), parameter, public :: REDIS_KEEPALIVE_INTERVAL    = 15
    integer(c_int), parameter, public :: REDIS_CONNECT_RETRIES       = 10

    integer(c_int), parameter, public :: REDIS_OPT_NONBLOCK          = int(z'01')
    integer(c_int), parameter, public :: REDIS_OPT_REUSEADDR         = int(z'02')
    integer(c_int), parameter, public :: REDIS_OPT_NOAUTOFREE        = int(z'04')
    integer(c_int), parameter, public :: REDIS_OPT_NO_PUSH_AUTOFREE  = int(z'08')
    integer(c_int), parameter, public :: REDIS_OPT_NOAUTOFREEREPLIES = int(z'10')
    integer(c_int), parameter, public :: REDIS_OPT_PREFER_IPV4       = int(z'20')
    integer(c_int), parameter, public :: REDIS_OPT_PREFER_IPV6       = int(z'40')
    integer(c_int), parameter, public :: REDIS_OPT_PREFER_IP_UNSPEC  = ior(REDIS_OPT_PREFER_IPV4, REDIS_OPT_PREFER_IPV6)
    integer(c_int), parameter, public :: REDIS_OPT_SET_SOCK_CLOEXEC  = int(z'80')

    ! enum redisConnectionType
    integer(c_int), parameter, public :: REDIS_CONN_TCP    = 0
    integer(c_int), parameter, public :: REDIS_CONN_UNIX   = 1
    integer(c_int), parameter, public :: REDIS_CONN_USERFD = 2

    ! struct redisReply
    type, bind(c), public :: redis_reply
        integer(c_int)       :: type       = 0             ! int type
        integer(c_long_long) :: integer    = 0_c_long_long ! long long integer
        real(c_double)       :: dval       = 0.0_c_double  ! double dval
        integer(c_size_t)    :: len        = 0_c_size_t    ! size_t len
        type(c_ptr)          :: str        = c_null_ptr    ! char *str
        character(c_char)    :: vtype(0:3) = c_null_char   ! char vtype[4]
        integer(c_size_t)    :: elements   = 0_c_size_t    ! size_t elements
        type(c_ptr)          :: element    = c_null_ptr    ! struct redisReply **element
    end type redis_reply

    public :: redis_push_fn

    abstract interface
        ! void redisPushFn(void *privdata, void *reply)
        subroutine redis_push_fn(priv_data, reply) bind(c)
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: priv_data
            type(c_ptr), intent(in), value :: reply
        end subroutine redis_push_fn
    end interface

    public :: free_reply_object
    public :: redis_append_command_argv
    public :: redis_append_formatted_command
    public :: redis_buffer_read
    public :: redis_buffer_write
    public :: redis_command
    public :: redis_command_argv
    public :: redis_connect
    public :: redis_connect_bind_non_block
    public :: redis_connect_bind_non_block_with_reuse
    public :: redis_connect_fd
    public :: redis_connect_non_block
    public :: redis_connect_unix
    public :: redis_connect_unix_non_block
    public :: redis_connect_unix_with_timeout
    public :: redis_connect_with_options
    public :: redis_connect_with_timeout
    public :: redis_enable_keep_alive
    public :: redis_enable_keep_alive_with_interval
    public :: redis_format_command_argv
    public :: redis_free
    public :: redis_free_command
    public :: redis_free_keep_fd
    public :: redis_get_error
    public :: redis_get_error_str
    public :: redis_get_reply
    public :: redis_get_reply_from_reader
    public :: redis_reader_create
    public :: redis_reconnect
    public :: redis_set_push_callback
    public :: redis_set_tcp_user_timeout
    public :: redis_set_timeout

    interface
        ! void freeReplyObject(void *reply)
        subroutine free_reply_object(reply) bind(c, name='freeReplyObject')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: reply
        end subroutine free_reply_object

        ! int redisBufferRead(redisContext *c)
        function redis_buffer_read(c) bind(c, name='redisBufferRead')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
            integer(c_int)                 :: redis_buffer_read
        end function redis_buffer_read

        ! int redisBufferWrite(redisContext *c, int *done)
        function redis_buffer_write(c, done) bind(c, name='redisBufferWrite')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: c
            integer(c_int), intent(out)       :: done
            integer(c_int)                    :: redis_buffer_write
        end function redis_buffer_write

        ! redisContext *redisConnectFd(redisFD fd)
        function redis_connect_fd(fd) bind(c, name='redisConnectFd')
            import :: c_ptr, redis_fd
            implicit none
            integer(redis_fd), intent(in), value :: fd
            type(c_ptr)                          :: redis_connect_fd
        end function redis_connect_fd

        ! redisContext *redisConnectWithOptions(const redisOptions *options)
        function redis_connect_with_options(options) bind(c, name='redisConnectWithOptions')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: options
            type(c_ptr)                    :: redis_connect_with_options
        end function redis_connect_with_options

        ! int redisEnableKeepAlive(redisContext *c)
        function redis_enable_keep_alive(c) bind(c, name='redisEnableKeepAlive')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
            integer(c_int)                 :: redis_enable_keep_alive
        end function redis_enable_keep_alive

        ! int redisEnableKeepAliveWithInterval(redisContext *c, int interval)
        function redis_enable_keep_alive_with_interval(c, interval) bind(c, name='redisEnableKeepAliveWithInterval')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: c
            integer(c_int), intent(in), value :: interval
            integer(c_int)                    :: redis_enable_keep_alive_with_interval
        end function redis_enable_keep_alive_with_interval

        ! void redisFree(redisContext *c)
        subroutine redis_free(c) bind(c, name='redisFree')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
        end subroutine redis_free

        ! void redisFreeCommand(char *cmd)
        subroutine redis_free_command(cmd) bind(c, name='redisFreeCommand')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cmd
        end subroutine redis_free_command

        ! redisFD redisFreeKeepFd(redisContext *c)
        function redis_free_keep_fd(c) bind(c, name='redisFreeKeepFd')
            import :: c_ptr, redis_fd
            implicit none
            type(c_ptr), intent(in), value :: c
            integer(redis_fd)              :: redis_free_keep_fd
        end function redis_free_keep_fd

        ! int redisGetReply(redisContext *c, void **reply)
        function redis_get_reply(c, reply) bind(c, name='redisGetReply')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
            type(c_ptr), intent(out)       :: reply
            integer(c_int)                 :: redis_get_reply
        end function redis_get_reply

        ! int redisGetReplyFromReader(redisContext *c, void **reply)
        function redis_get_reply_from_reader(c, reply) bind(c, name='redisGetReplyFromReader')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
            type(c_ptr), intent(out)       :: reply
            integer(c_int)                 :: redis_get_reply_from_reader
        end function redis_get_reply_from_reader

        ! redisReader *redisReaderCreate(void)
        function redis_reader_create() bind(c, name='redisReaderCreate')
            import :: c_ptr
            implicit none
            type(c_ptr) :: redis_reader_create
        end function redis_reader_create

        ! int redisReconnect(redisContext *c)
        function redis_reconnect(c) bind(c, name='redisReconnect')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: c
            integer(c_int)                 :: redis_reconnect
        end function redis_reconnect

        ! int redisSetTcpUserTimeout(redisContext *c, unsigned int timeout)
        function redis_set_tcp_user_timeout(c, timeout) bind(c, name='redisSetTcpUserTimeout')
            import :: c_int, c_ptr, c_unsigned
            implicit none
            type(c_ptr),         intent(in), value :: c
            integer(c_unsigned), intent(in), value :: timeout
            integer(c_int)                         :: redis_set_tcp_user_timeout
        end function redis_set_tcp_user_timeout
    end interface

    interface
        ! int redisSetTimeout_(redisContext *c, int64_t sec, int64_t usec)
        function redis_set_timeout(c, sec, usec) bind(c, name='redisSetTimeout_')
            import :: c_int, c_int64_t, c_ptr
            implicit none
            type(c_ptr),        intent(in), value :: c
            integer(c_int64_t), intent(in), value :: sec
            integer(c_int64_t), intent(in), value :: usec
            integer(c_int)                        :: redis_set_timeout
        end function redis_set_timeout
    end interface

    interface
        ! int redisGetError_(redisContext *c)
        function redis_get_error(c) bind(c, name='redisGetError_')
            import :: c_int, c_ptr
            type(c_ptr), intent(in), value :: c
            integer(c_int)                 :: redis_get_error
        end function redis_get_error
    end interface
contains
    function redis_append_command_argv(c, argv) result(rc)
        type(c_ptr),          intent(in)    :: c
        character(*), target, intent(inout) :: argv(:)
        integer                             :: rc

        interface
            ! int redisAppendCommandArgv(redisContext *c, int argc, const char **argv, const size_t *argvlen)
            function redis_append_command_argv_(c, argc, argv, argvlen) bind(c, name='redisAppendCommandArgv')
                import :: c_int, c_ptr, c_size_t
                implicit none
                type(c_ptr),       intent(in), value :: c
                integer(c_int),    intent(in), value :: argc
                type(c_ptr),       intent(in)        :: argv(*)
                integer(c_size_t), intent(in)        :: argvlen(*)
                integer(c_int)                       :: redis_append_command_argv_
            end function redis_append_command_argv_
        end interface

        integer(c_size_t) :: argvlen_(size(argv))
        type(c_ptr)       :: argv_(size(argv))

        integer :: i

        rc = REDIS_ERR
        if (.not. c_associated(c) .or. size(argv) == 0) return

        do i = 1, size(argv)
            argvlen_(i) = len_trim(argv(i), c_size_t)
            argv_(i)    = c_loc(argv(i))
        end do

        rc = redis_append_command_argv_(c, size(argv), argv_, argvlen_)
    end function redis_append_command_argv

    function redis_append_formatted_command(c, cmd) result(rc)
        type(c_ptr),  intent(in) :: c
        character(*), intent(in) :: cmd
        integer                  :: rc

        interface
            ! int redisAppendFormattedCommand(redisContext *c, const char *cmd, size_t len)
            function redis_append_formatted_command_(c, cmd, len) bind(c, name='redisAppendFormattedCommand')
                import :: c_char, c_int, c_ptr, c_size_t
                implicit none
                type(c_ptr),       intent(in), value :: c
                character(c_char), intent(in)        :: cmd
                integer(c_size_t), intent(in), value :: len
                integer(c_int)                       :: redis_append_formatted_command_
            end function redis_append_formatted_command_
        end interface

        rc = redis_append_formatted_command_(c, trim(cmd), len_trim(cmd, c_size_t))
    end function redis_append_formatted_command

    function redis_command(c, arg) result(reply)
        type(c_ptr),  intent(in) :: c
        character(*), intent(in) :: arg
        type(c_ptr)              :: reply

        interface
            ! void *redisCommand_(redisContext *c, const char *argv)
            function redis_command_(c, arg) bind(c, name='redisCommand_')
                import :: c_char, c_ptr
                implicit none
                type(c_ptr),       intent(in), value :: c
                character(c_char), intent(in)        :: arg
                type(c_ptr)                          :: redis_command_
            end function redis_command_
        end interface

        reply = redis_command_(c, f_c_str(arg))
    end function redis_command

    function redis_command_argv(c, argv) result(reply)
        type(c_ptr),          intent(in)    :: c
        character(*), target, intent(inout) :: argv(:)
        type(c_ptr)                         :: reply

        interface
            ! void *redisCommandArgv(redisContext *c, int argc, const char **argv, const size_t *argvlen)
            function redis_command_argv_(c, argc, argv, argvlen) bind(c, name='redisCommandArgv')
                import :: c_int, c_ptr, c_size_t
                implicit none
                type(c_ptr),       intent(in), value :: c
                integer(c_int),    intent(in), value :: argc
                type(c_ptr),       intent(in)        :: argv(*)
                integer(c_size_t), intent(in)        :: argvlen(*)
                type(c_ptr)                          :: redis_command_argv_
            end function redis_command_argv_
        end interface

        integer(c_size_t) :: argvlen_(size(argv))
        type(c_ptr)       :: argv_(size(argv))

        integer :: i

        reply = c_null_ptr
        if (.not. c_associated(c) .or. size(argv) == 0) return

        do i = 1, size(argv)
            argvlen_(i) = len_trim(argv(i), c_size_t)
            argv_(i)    = c_loc(argv(i))
        end do

        reply = redis_command_argv_(c, size(argv), argv_, argvlen_)
    end function redis_command_argv

    function redis_connect(ip, port) result(context)
        character(*), intent(in) :: ip
        integer,      intent(in) :: port
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnect(const char *ip, int port)
            function redis_connect_(ip, port) bind(c, name='redisConnect')
                import :: c_char, c_int, c_ptr
                implicit none
                character(c_char), intent(in)        :: ip
                integer(c_int),    intent(in), value :: port
                type(c_ptr)                          :: redis_connect_
            end function redis_connect_
        end interface

        context = redis_connect_(f_c_str(ip), port)
    end function redis_connect

    function redis_connect_bind_non_block(ip, port, source_addr) result(context)
        character(*), intent(in) :: ip
        integer,      intent(in) :: port
        character(*), intent(in) :: source_addr
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnectBindNonBlock(const char *ip, int port, const char *source_addr)
            function redis_connect_bind_non_block_(ip, port, source_addr) bind(c, name='redisConnectBindNonBlock')
                import :: c_char, c_int, c_ptr
                implicit none
                character(c_char), intent(in)        :: ip
                integer(c_int),    intent(in), value :: port
                character(c_char), intent(in)        :: source_addr
                type(c_ptr)                          :: redis_connect_bind_non_block_
            end function redis_connect_bind_non_block_
        end interface

        context = redis_connect_bind_non_block_(f_c_str(ip), port, f_c_str(source_addr))
    end function redis_connect_bind_non_block

    function redis_connect_bind_non_block_with_reuse(ip, port, source_addr) result(context)
        character(*), intent(in) :: ip
        integer,      intent(in) :: port
        character(*), intent(in) :: source_addr
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnectBindNonBlockWithReuse(const char *ip, int port, const char *source_addr)
            function redis_connect_bind_non_block_with_reuse_(ip, port, source_addr) bind(c, name='redisConnectBindNonBlockWithReuse')
                import :: c_char, c_int, c_ptr
                implicit none
                character(c_char), intent(in)        :: ip
                integer(c_int),    intent(in), value :: port
                character(c_char), intent(in)        :: source_addr
                type(c_ptr)                          :: redis_connect_bind_non_block_with_reuse_
            end function redis_connect_bind_non_block_with_reuse_
        end interface

        context = redis_connect_bind_non_block_with_reuse_(f_c_str(ip), port, f_c_str(source_addr))
    end function redis_connect_bind_non_block_with_reuse

    function redis_connect_non_block(ip, port) result(context)
        character(*), intent(in) :: ip
        integer,      intent(in) :: port
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnectNonBlock(const char *ip, int port)
            function redis_connect_non_block_(ip, port) bind(c, name='redisConnectNonBlock')
                import :: c_char, c_int, c_ptr
                implicit none
                character(c_char), intent(in)        :: ip
                integer(c_int),    intent(in), value :: port
                type(c_ptr)                          :: redis_connect_non_block_
            end function redis_connect_non_block_
        end interface

        context = redis_connect_non_block_(f_c_str(ip), port)
    end function redis_connect_non_block

    function redis_connect_unix(path) result(context)
        character(*), intent(in) :: path
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnectUnix(const char *path)
            function redis_connect_unix_(path) bind(c, name='redisConnectUnix')
                import :: c_char, c_ptr
                implicit none
                character(c_char), intent(in) :: path
                type(c_ptr)                   :: redis_connect_unix_
            end function redis_connect_unix_
        end interface

        context = redis_connect_unix_(f_c_str(path))
    end function redis_connect_unix

    function redis_connect_unix_non_block(path) result(context)
        character(*), intent(in) :: path
        type(c_ptr)              :: context

        interface
            ! redisContext *redisConnectUnixNonBlock(const char *path)
            function redis_connect_unix_non_block_(path) bind(c, name='redisConnectUnixNonBlock')
                import :: c_char, c_ptr
                implicit none
                character(c_char), intent(in) :: path
                type(c_ptr)                   :: redis_connect_unix_non_block_
            end function redis_connect_unix_non_block_
        end interface

        context = redis_connect_unix_non_block_(f_c_str(path))
    end function redis_connect_unix_non_block

    function redis_connect_unix_with_timeout(path, sec, usec) result(context)
        character(*),       intent(in) :: path
        integer(c_int64_t), intent(in) :: sec
        integer(c_int64_t), intent(in) :: usec
        type(c_ptr)                    :: context

        interface
            ! redisContext *redisConnectUnixWithTimeout_(const char *path, int64_t sec, int64_t usec)
            function redis_connect_unix_with_timeout_(path, sec, usec) bind(c, name='redisConnectUnixWithTimeout_')
                import :: c_char, c_int64_t, c_ptr
                implicit none
                character(c_char),  intent(in)        :: path
                integer(c_int64_t), intent(in), value :: sec
                integer(c_int64_t), intent(in), value :: usec
                type(c_ptr)                           :: redis_connect_unix_with_timeout_
            end function redis_connect_unix_with_timeout_
        end interface

        context = redis_connect_unix_with_timeout_(f_c_str(path), sec, usec)
    end function redis_connect_unix_with_timeout

    function redis_connect_with_timeout(ip, port, sec, usec) result(context)
        character(*),       intent(in) :: ip
        integer(c_int),     intent(in) :: port
        integer(c_int64_t), intent(in) :: sec
        integer(c_int64_t), intent(in) :: usec
        type(c_ptr)                    :: context

        interface
            ! redisContext *redisConnectWithTimeout_(const char *ip, int port, int64_t sec, int64_t usec)
            function redis_connect_with_timeout_(ip, port, sec, usec) bind(c, name='redisConnectWithTimeout_')
                import :: c_char, c_int, c_int64_t, c_ptr
                implicit none
                character(c_char),  intent(in)        :: ip
                integer(c_int),     intent(in), value :: port
                integer(c_int64_t), intent(in), value :: sec
                integer(c_int64_t), intent(in), value :: usec
                type(c_ptr)                           :: redis_connect_with_timeout_
            end function redis_connect_with_timeout_
        end interface

        context = redis_connect_with_timeout_(f_c_str(ip), port, sec, usec)
    end function redis_connect_with_timeout

    function redis_format_command_argv(target, argv) result(n)
        character(:), allocatable, intent(out)   :: target
        character(*), target,      intent(inout) :: argv(:)
        integer(c_long_long)                     :: n

        interface
            ! long long redisFormatCommandArgv(char **target, int argc, const char **argv, const size_t *argvlen)
            function redis_format_command_argv_(target, argc, argv, argvlen) bind(c, name='redisFormatCommandArgv')
                import :: c_int, c_long_long, c_ptr, c_size_t
                implicit none
                type(c_ptr),       intent(out)       :: target
                integer(c_int),    intent(in), value :: argc
                type(c_ptr),       intent(in)        :: argv(*)
                integer(c_size_t), intent(in)        :: argvlen(*)
                integer(c_long_long)                 :: redis_format_command_argv_
            end function redis_format_command_argv_
        end interface

        integer(c_size_t) :: argvlen_(size(argv))
        type(c_ptr)       :: argv_(size(argv))

        integer     :: i
        type(c_ptr) :: ptr

        if (size(argv) == 0) then
            n = 0
            target = ''
            return
        end if

        do i = 1, size(argv)
            argvlen_(i) = len_trim(argv(i), c_size_t)
            argv_(i)    = c_loc(argv(i))
        end do

        n = redis_format_command_argv_(ptr, size(argv), argv_, argvlen_)
        call c_f_str_ptr(ptr, target)
        call redis_free_command(ptr)
    end function redis_format_command_argv

    function redis_get_error_str(c) result(str)
        type(c_ptr), intent(in)   :: c
        character(:), allocatable :: str

        interface
            ! void *redisGetErrorStr_(redisContext *c)
            function redis_get_error_str_(c) bind(c, name='redisGetErrorStr_')
                import :: c_ptr
                type(c_ptr), intent(in), value :: c
                type(c_ptr)                    :: redis_get_error_str_
            end function redis_get_error_str_
        end interface

        type(c_ptr) :: ptr

        ptr = redis_get_error_str_(c)
        call c_f_str_ptr(ptr, str)
    end function redis_get_error_str

    subroutine redis_set_push_callback(c, fn)
        type(c_ptr), intent(in), value :: c
        procedure(redis_push_fn)       :: fn

        interface
            ! redisPushFn *redisSetPushCallback(redisContext *c, redisPushFn *fn)
            function redis_set_push_callback_(c, fn) bind(c, name='redisSetPushCallback')
                import :: c_funptr, c_ptr
                implicit none
                type(c_ptr),    intent(in), value :: c
                type(c_funptr), intent(in), value :: fn
                type(c_funptr)                    :: redis_set_push_callback_
            end function redis_set_push_callback_
        end interface

        type(c_funptr) :: fn_, ptr

        fn_ = c_funloc(fn)
        ptr = redis_set_push_callback_(c, fn_)
    end subroutine redis_set_push_callback
end module redis
