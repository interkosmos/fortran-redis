program main
    use :: redis
    implicit none (type, external)

    integer     :: err
    type(c_ptr) :: ctx, reply

    ctx = redis_connect('127.0.0.1', 6379)

    if (.not. c_associated(ctx)) then
        print '("failed to allocate redis context")'
        stop
    end if

    err = redis_get_error(ctx)

    if (err /= 0) then
        print '("connect error: ", a)', redis_get_error_str(ctx)
        call redis_free(ctx)
        stop
    end if

    print '("waiting for stream data ...")'

    do
        reply = redis_command(ctx, 'XREAD BLOCK 0 STREAMS telemetry:temp $')

        if (.not. c_associated(reply)) then
            print '("XREAD failed: ", a)', redis_get_error_str(ctx)
            exit
        end if

        call print_reply(reply, 0)
        call free_reply_object(reply)
    end do

    call redis_free(ctx)
contains
    recursive subroutine print_reply(reply, depth)
        type(c_ptr), intent(in) :: reply
        integer,     intent(in) :: depth

        character(:), allocatable  :: str
        integer                    :: i
        type(redis_reply), pointer :: r
        type(c_ptr),       pointer :: elements(:)

        if (.not. c_associated(reply)) return
        call c_f_pointer(reply, r)

        select case (r%type)
            case (REDIS_REPLY_STRING, REDIS_REPLY_STATUS)
                call c_f_str_ptr(r%str, str)
                print '(2a)', repeat(' ', depth * 2), trim(str)

            case (REDIS_REPLY_INTEGER)
                print '(a, i0)', repeat(' ', depth * 2), r%integer

            case (REDIS_REPLY_ARRAY)
                call c_f_pointer(r%element, elements, [ r%elements ])

                do i = 1, r%elements
                    call print_reply(elements(i), depth + 1)
                end do

            case (REDIS_REPLY_NIL)
                print '(2a)', repeat(' ', depth * 2), '(nil)'

            case (REDIS_REPLY_ERROR)
                call c_f_str_ptr(r%str, str)
                print '(3a)', repeat(' ', depth * 2), 'ERROR: ', trim(str)

            case default
                print '(2a)', repeat(' ', depth * 2), '(unknown)'
        end select
    end subroutine print_reply
end program main
