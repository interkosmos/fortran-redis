program main
    use :: redis
    implicit none (type, external)

    character(256) :: cmd
    character(29)  :: ts
    integer        :: err
    real           :: tv
    type(c_ptr)    :: ctx, reply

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

    call random_init(.false., .false.)

    do
        call random_number(tv)
        tv = tv * 10000
        ts = iso8601()

        write (cmd, '("XADD telemetry:temp * ts ", a, " value ", f0.2, " sensor sensor-1")') ts, tv
        print '(a)', trim(cmd)

        reply = redis_command(ctx, cmd)

        if (.not. c_associated(reply)) then
            print '("XADD failed: ", a)', redis_get_error_str(ctx)
            exit
        end if

        call free_reply_object(reply)
        call sleep(1)
    end do

    call redis_free(ctx)
contains
    function iso8601()
        character(*), parameter :: ISO_FMT = &
            '(i4, 2("-", i2.2), "T", 2(i0.2, ":"), i0.2, ".", i0.3, a, ":", a)'

        character(29) :: iso8601
        character(5)  :: zone
        integer       :: dt(8)

        call date_and_time(values=dt, zone=zone)
        write (iso8601, ISO_FMT) dt(1), dt(2), dt(3), dt(5), dt(6), dt(7), dt(8), zone(1:3), zone(4:5)
    end function iso8601
end program main
