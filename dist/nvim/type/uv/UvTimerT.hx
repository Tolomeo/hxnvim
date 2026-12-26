package nvim.type.uv;

/**
	 # `uv_timer_t` - Timer handle
	
	 > [`uv_handle_t`][] functions also apply.
	
	 Timer handles are used to schedule callbacks to be called in the future.
**/
@:structInit class UvTimerT {
	@:native("again")
	private extern function __again(self:nvim.type.uv.UvTimerT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the timer, and if it is repeating restart it using the repeat value as the
		 timeout. If the timer has never been started before it raises `EINVAL`.
		
		```lua
		success:
		    | 0
		
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function again(self:nvim.type.uv.UvTimerT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __again(self);
	}

	@:native("close")
	private extern function __close(self:nvim.type.uv.UvHandleT, ?callback:() -> Dynamic):Dynamic;

	/**
		 Request handle to be closed. `callback` will be called asynchronously after this
		 call. This MUST be called on each handle before memory is released.
		
		 Handles that wrap file descriptors are closed immediately but `callback` will
		 still be deferred to the next iteration of the event loop. It gives you a chance
		 to free up any resources associated with the handle.
		
		 In-progress requests, like `uv_connect_t` or `uv_write_t`, are cancelled and
		 have their callbacks called asynchronously with `ECANCELED`.
	**/
	inline public function close(self:nvim.type.uv.UvHandleT, ?callback:() -> Dynamic):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __close(self, callback);
	}

	@:native("fileno")
	private extern function __fileno(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the platform dependent file descriptor equivalent.
		
		 The following handles are supported: TCP, pipes, TTY, UDP and poll. Passing any
		 other handle type will fail with `EINVAL`.
		
		 If a handle doesn't have an attached file descriptor yet or the handle itself
		 has been closed, this function will return `EBADF`.
		 **Warning**:
		 Be very careful when using this function. libuv assumes it's in
		 control of the file descriptor so any change to it may lead to malfunction.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function fileno(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __fileno(self);
	}

	@:native("get_due_in")
	private extern function __get_due_in(self:nvim.type.uv.UvTimerT):Int;

	/**
		 Get the timer due value or 0 if it has expired. The time is relative to `uv.now()`.
	**/
	inline public function get_due_in(self:nvim.type.uv.UvTimerT):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __get_due_in(self);
	}

	@:native("get_repeat")
	private extern function __get_repeat(self:nvim.type.uv.UvTimerT):Int;

	/**
		 Get the timer repeat value.
	**/
	inline public function get_repeat(self:nvim.type.uv.UvTimerT):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __get_repeat(self);
	}

	@:native("get_type")
	private extern function __get_type(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<String, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the name of the struct for a given handle (e.g. `"pipe"` for `uv_pipe_t`)
		 and the libuv enum integer for the handle's type (`uv_handle_type`).
	**/
	inline public function get_type(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return2<String, Int> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __get_type(self);
	}

	@:native("has_ref")
	private extern function __has_ref(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns `true` if the handle referenced, `false` if not.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function has_ref(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __has_ref(self);
	}

	@:native("is_active")
	private extern function __is_active(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns `true` if the handle is active, `false` if it's inactive. What "active”
		 means depends on the type of handle:
		
		   - A [`uv_async_t`][] handle is always active and cannot be deactivated, except
		   by closing it with `uv.close()`.
		
		   - A [`uv_pipe_t`][], [`uv_tcp_t`][], [`uv_udp_t`][], etc. handle - basically
		   any handle that deals with I/O - is active when it is doing something that
		   involves I/O, like reading, writing, connecting, accepting new connections,
		   etc.
		
		   - A [`uv_check_t`][], [`uv_idle_t`][], [`uv_timer_t`][], etc. handle is active
		   when it has been started with a call to `uv.check_start()`, `uv.idle_start()`,
		   `uv.timer_start()` etc. until it has been stopped with a call to its
		   respective stop function.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function is_active(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __is_active(self);
	}

	@:native("is_closing")
	private extern function __is_closing(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns `true` if the handle is closing or closed, `false` otherwise.
		 **Note**:
		 This function should only be used between the initialization of the
		 handle and the arrival of the close callback.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function is_closing(self:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __is_closing(self);
	}

	@:native("recv_buffer_size")
	private extern function __recv_buffer_size(self:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets or sets the size of the receive buffer that the operating system uses for
		 the socket.
		
		 If `size` is omitted (or `0`), this will return the current send buffer size; otherwise, this will use `size` to set the new send buffer size.
		
		 This function works for TCP, pipe and UDP handles on Unix and for TCP and UDP
		 handles on Windows.
		 **Note**:
		 Linux will set double the size and return double the size of the
		 original set value.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function recv_buffer_size(self:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __recv_buffer_size(self, size);
	}

	@:native("ref")
	private extern function __ref(self:nvim.type.uv.UvHandleT):Dynamic;

	/**
		 Reference the given handle. References are idempotent, that is, if a handle is
		 already referenced calling this function again will have no effect.
	**/
	inline public function ref(self:nvim.type.uv.UvHandleT):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __ref(self);
	}

	@:native("send_buffer_size")
	private extern function __send_buffer_size(self:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets or sets the size of the send buffer that the operating system uses for the
		 socket.
		
		 If `size` is omitted (or `0`), this will return the current send buffer size; otherwise, this will use `size` to set the new send buffer size.
		
		 This function works for TCP, pipe and UDP handles on Unix and for TCP and UDP
		 handles on Windows.
		 **Note**:
		 Linux will set double the size and return double the size of the
		 original set value.
		
		```lua
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function send_buffer_size(self:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __send_buffer_size(self, size);
	}

	@:native("set_repeat")
	private extern function __set_repeat(self:nvim.type.uv.UvTimerT, repeat_:Int):Dynamic;

	/**
		 Set the repeat interval value in milliseconds. The timer will be scheduled to
		 run on the given interval, regardless of the callback execution duration, and
		 will follow normal timer semantics in the case of a time-slice overrun.
		
		 For example, if a 50 ms repeating timer first runs for 17 ms, it will be
		 scheduled to run again 33 ms later. If other tasks consume more than the 33 ms
		 following the first timer callback, then the callback will run as soon as
		 possible.
	**/
	inline public function set_repeat(self:nvim.type.uv.UvTimerT, repeat_:Int):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __set_repeat(self, repeat_);
	}

	@:native("start")
	private extern function __start(self:nvim.type.uv.UvTimerT, timeout:Int, repeat_:Int, callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the timer. `timeout` and `repeat` are in milliseconds.
		
		 If `timeout` is zero, the callback fires on the next event loop iteration. If
		 `repeat` is non-zero, the callback fires first after `timeout` milliseconds and
		 then repeatedly after `repeat` milliseconds.
		
		```lua
		success:
		    | 0
		
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function start(self:nvim.type.uv.UvTimerT, timeout:Int, repeat_:Int, callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __start(self, timeout, repeat_, callback);
	}

	@:native("stop")
	private extern function __stop(self:nvim.type.uv.UvTimerT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the timer, the callback will not be called anymore.
		
		```lua
		success:
		    | 0
		
		err_name:
		    | 'E2BIG' -- argument list too long.
		    | 'EACCES' -- permission denied.
		    | 'EADDRINUSE' -- address already in use.
		    | 'EADDRNOTAVAIL' -- address not available.
		    | 'EAFNOSUPPORT' -- address family not supported.
		    | 'EAGAIN' -- resource temporarily unavailable.
		    | 'EAI_ADDRFAMILY' -- address family not supported.
		    | 'EAI_AGAIN' -- temporary failure.
		    | 'EAI_BADFLAGS' -- bad ai_flags value.
		    | 'EAI_BADHINTS' -- invalid value for hints.
		    | 'EAI_CANCELED' -- request canceled.
		    | 'EAI_FAIL' -- permanent failure.
		    | 'EAI_FAMILY' -- ai_family not supported.
		    | 'EAI_MEMORY' -- out of memory.
		    | 'EAI_NODATA' -- no address.
		    | 'EAI_NONAME' -- unknown node or service.
		    | 'EAI_OVERFLOW' -- argument buffer overflow.
		    | 'EAI_PROTOCOL' -- resolved protocol is unknown.
		    | 'EAI_SERVICE' -- service not available for socket type.
		    | 'EAI_SOCKTYPE' -- socket type not supported.
		    | 'EALREADY' -- connection already in progress.
		    | 'EBADF' -- bad file descriptor.
		    | 'EBUSY' -- resource busy or locked.
		    | 'ECANCELED' -- operation canceled.
		    | 'ECHARSET' -- invalid Unicode character.
		    | 'ECONNABORTED' -- software caused connection abort.
		    | 'ECONNREFUSED' -- connection refused.
		    | 'ECONNRESET' -- connection reset by peer.
		    | 'EDESTADDRREQ' -- destination address required.
		    | 'EEXIST' -- file already exists.
		    | 'EFAULT' -- bad address in system call argument.
		    | 'EFBIG' -- file too large.
		    | 'EHOSTUNREACH' -- host is unreachable.
		    | 'EINTR' -- interrupted system call.
		    | 'EINVAL' -- invalid argument.
		    | 'EIO' -- i/o error.
		    | 'EISCONN' -- socket is already connected.
		    | 'EISDIR' -- illegal operation on a directory.
		    | 'ELOOP' -- too many symbolic links encountered.
		    | 'EMFILE' -- too many open files.
		    | 'EMSGSIZE' -- message too long.
		    | 'ENAMETOOLONG' -- name too long.
		    | 'ENETDOWN' -- network is down.
		    | 'ENETUNREACH' -- network is unreachable.
		    | 'ENFILE' -- file table overflow.
		    | 'ENOBUFS' -- no buffer space available.
		    | 'ENODEV' -- no such device.
		    | 'ENOENT' -- no such file or directory.
		    | 'ENOMEM' -- not enough memory.
		    | 'ENONET' -- machine is not on the network.
		    | 'ENOPROTOOPT' -- protocol not available.
		    | 'ENOSPC' -- no space left on device.
		    | 'ENOSYS' -- function not implemented.
		    | 'ENOTCONN' -- socket is not connected.
		    | 'ENOTDIR' -- not a directory.
		    | 'ENOTEMPTY' -- directory not empty.
		    | 'ENOTSOCK' -- socket operation on non-socket.
		    | 'ENOTSUP' -- operation not supported on socket.
		    | 'EOVERFLOW' -- value too large for defined data type.
		    | 'EPERM' -- operation not permitted.
		    | 'EPIPE' -- broken pipe.
		    | 'EPROTO' -- protocol error.
		    | 'EPROTONOSUPPORT' -- protocol not supported.
		    | 'EPROTOTYPE' -- protocol wrong type for socket.
		    | 'ERANGE' -- result too large.
		    | 'EROFS' -- read-only file system.
		    | 'ESHUTDOWN' -- cannot send after transport endpoint shutdown.
		    | 'ESPIPE' -- invalid seek.
		    | 'ESRCH' -- no such process.
		    | 'ETIMEDOUT' -- connection timed out.
		    | 'ETXTBSY' -- text file is busy.
		    | 'EXDEV' -- cross-device link not permitted.
		    | 'UNKNOWN' -- unknown error.
		    | 'EOF' -- end of file.
		    | 'ENXIO' -- no such device or address.
		    | 'EMLINK' -- too many links.
		    | 'ENOTTY' -- inappropriate ioctl for device.
		    | 'EFTYPE' -- inappropriate file type or format.
		    | 'EILSEQ' -- illegal byte sequence.
		    | 'ESOCKTNOSUPPORT' -- socket type not supported.
		```
	**/
	inline public function stop(self:nvim.type.uv.UvTimerT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = self;
		return __stop(self);
	}

	@:native("unref")
	private extern function __unref(self:nvim.type.uv.UvHandleT):Dynamic;

	/**
		 Un-reference the given handle. References are idempotent, that is, if a handle
		 is not referenced calling this function again will have no effect.
	**/
	inline public function unref(self:nvim.type.uv.UvHandleT):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = self;
		return __unref(self);
	}

}