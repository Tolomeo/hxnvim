package nvim.type;

@:structInit class Constants {
	extern public var AF_APPLETALK : String;

	extern public var AF_ATMPVC : String;

	extern public var AF_AX25 : String;

	extern public var AF_INET : String;

	extern public var AF_INET6 : String;

	extern public var AF_IPX : String;

	extern public var AF_NETLINK : String;

	extern public var AF_PACKET : String;

	/**
		 # Address Families
	**/
	extern public var AF_UNIX : String;

	extern public var AF_X25 : String;

	/**
		 # FS Modification Times
	**/
	extern public var FS_UTIME_NOW : String;

	extern public var FS_UTIME_OMIT : String;

	extern public var SIGABRT : String;

	extern public var SIGALRM : String;

	extern public var SIGBREAK : String;

	extern public var SIGBUS : String;

	extern public var SIGCHLD : String;

	extern public var SIGCONT : String;

	extern public var SIGFPE : String;

	/**
		 # Signals
	**/
	extern public var SIGHUP : String;

	extern public var SIGILL : String;

	extern public var SIGINT : String;

	extern public var SIGIO : String;

	extern public var SIGIOT : String;

	extern public var SIGKILL : String;

	extern public var SIGLOST : String;

	extern public var SIGPIPE : String;

	extern public var SIGPOLL : String;

	extern public var SIGPROF : String;

	extern public var SIGPWR : String;

	extern public var SIGQUIT : String;

	extern public var SIGSEGV : String;

	extern public var SIGSTKFLT : String;

	extern public var SIGSTOP : String;

	extern public var SIGSYS : String;

	extern public var SIGTERM : String;

	extern public var SIGTRAP : String;

	extern public var SIGTSTP : String;

	extern public var SIGTTIN : String;

	extern public var SIGTTOU : String;

	extern public var SIGURG : String;

	extern public var SIGUSR1 : String;

	extern public var SIGUSR2 : String;

	extern public var SIGVTALRM : String;

	extern public var SIGWINCH : String;

	extern public var SIGXCPU : String;

	extern public var SIGXFSZ : String;

	extern public var SOCK_DGRAM : String;

	extern public var SOCK_RAW : String;

	extern public var SOCK_RDM : String;

	extern public var SOCK_SEQPACKET : String;

	/**
		 # Socket Types
	**/
	extern public var SOCK_STREAM : String;

	extern public var TTY_MODE_IO : String;

	/**
		 # TTY Modes
	**/
	extern public var TTY_MODE_NORMAL : String;

	extern public var TTY_MODE_RAW : String;

	extern public var TTY_MODE_RAW_VT : String;

}

@:structInit class Uv {
	@:native("accept")
	@:luaDotMethod
	private extern function __accept(stream:nvim.type.uv.UvStreamT, client_stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 This call is used in conjunction with `uv.listen()` to accept incoming
		 connections. Call this function after receiving a callback to accept the
		 connection.
		
		 When the connection callback is called it is guaranteed that this function
		 will complete successfully the first time. If you attempt to use it more than
		 once, it may fail. It is suggested to only call this function once per
		 connection call.
		 Example
		 ```lua
		 server:listen(128, function (err)
		   local client = uv.new_tcp()
		   server:accept(client)
		 end)
		 ```
		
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
	inline public function accept(stream:nvim.type.uv.UvStreamT, client_stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		final client_stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = client_stream;
		return __accept(stream, client_stream);
	}

	@:native("async_send")
	@:luaDotMethod
	private extern function __async_send(async:nvim.type.uv.UvAsyncT, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Wakeup the event loop and call the async handle's callback.
		 **Note**:
		 It's safe to call this function from any thread. The callback will be
		 called on the loop thread.
		 **Warning**:
		 libuv will coalesce calls to `uv.async_send(async)`, that is, not
		 every call to it will yield an execution of the callback. For example: if
		 `uv.async_send()` is called 5 times in a row before the callback is called, the
		 callback will only be called once. If `uv.async_send()` is called again after
		 the callback was called, it will be called again.
		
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
	inline public function async_send(async:nvim.type.uv.UvAsyncT, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final async:nvim.helper.Native.LuaObject<nvim.type.uv.UvAsyncT> = async;
		return __async_send(async, ...___);
	}

	/**
		 Returns an estimate of the default amount of parallelism a program should use. Always returns a non-zero value.
		
		 On Linux, inspects the calling thread’s CPU affinity mask to determine if it has been pinned to specific CPUs.
		
		 On Windows, the available parallelism may be underreported on systems with more than 64 logical CPUs.
		
		 On other platforms, reports the number of CPUs that the operating system considers to be online.
	**/
	@:luaDotMethod
	extern public function available_parallelism():Int;

	/**
		 Get backend file descriptor. Only kqueue, epoll, and event ports are supported.
		
		 This can be used in conjunction with `uv.run("nowait")` to poll in one thread
		 and run the event loop's callbacks in another
		 **Note**:
		 Embedding a kqueue fd in another kqueue pollset doesn't work on all
		 platforms. It's not an error to add the fd but it never generates events.
	**/
	@:luaDotMethod
	extern public function backend_fd():Null<Int>;

	/**
		 Get the poll timeout. The return value is in milliseconds, or -1 for no timeout.
	**/
	@:luaDotMethod
	extern public function backend_timeout():Int;

	@:native("cancel")
	@:luaDotMethod
	private extern function __cancel(req:nvim.type.uv.UvReqT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Cancel a pending request. Fails if the request is executing or has finished
		 executing. Only cancellation of `uv_fs_t`, `uv_getaddrinfo_t`,
		 `uv_getnameinfo_t` and `uv_work_t` requests is currently supported.
		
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
	inline public function cancel(req:nvim.type.uv.UvReqT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final req:nvim.helper.Native.LuaObject<nvim.type.uv.UvReqT> = req;
		return __cancel(req);
	}

	@:native("chdir")
	@:luaDotMethod
	private extern function __chdir(cwd:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the current working directory with the string `cwd`.
		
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
	inline public function chdir(cwd:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __chdir(cwd);
	}

	@:native("check_start")
	@:luaDotMethod
	private extern function __check_start(check:nvim.type.uv.UvCheckT, callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the handle with the given callback.
		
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
	inline public function check_start(check:nvim.type.uv.UvCheckT, callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final check:nvim.helper.Native.LuaObject<nvim.type.uv.UvCheckT> = check;
		return __check_start(check, callback);
	}

	@:native("check_stop")
	@:luaDotMethod
	private extern function __check_stop(check:nvim.type.uv.UvCheckT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function check_stop(check:nvim.type.uv.UvCheckT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final check:nvim.helper.Native.LuaObject<nvim.type.uv.UvCheckT> = check;
		return __check_stop(check);
	}

	@:native("clock_gettime")
	@:luaDotMethod
	private extern function __clock_gettime(clock_id:String):nvim.helper.Multireturn<Null<{ var sec : Int; var nsec : Int; }>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Obtain the current system time from a high-resolution real-time or monotonic
		 clock source. `clock_id` can be the string `"monotonic"` or `"realtime"`.
		
		 The real-time clock counts from the UNIX epoch (1970-01-01) and is subject
		 to time adjustments; it can jump back in time.
		
		 The monotonic clock counts from an arbitrary point in the past and never
		 jumps back in time.
		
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
	inline public function clock_gettime(clock_id:String):nvim.helper.Multireturn.Return3<Null<{ var sec : Int; var nsec : Int; }>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __clock_gettime(clock_id);
	}

	@:native("close")
	@:luaDotMethod
	private extern function __close(handle:nvim.type.uv.UvHandleT, ?callback:() -> Dynamic):Dynamic;

	/**
		 Request handle to be closed. `callback` will be called asynchronously after this
		 call. This MUST be called on each handle before memory is released.
		
		 Handles that wrap file descriptors are closed immediately but `callback` will
		 still be deferred to the next iteration of the event loop. It gives you a chance
		 to free up any resources associated with the handle.
		
		 In-progress requests, like `uv_connect_t` or `uv_write_t`, are cancelled and
		 have their callbacks called asynchronously with `ECANCELED`.
	**/
	inline public function close(handle:nvim.type.uv.UvHandleT, ?callback:() -> Dynamic):Dynamic {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __close(handle, callback);
	}

	extern public var constants : Constants;

	@:native("cpu_info")
	@:luaDotMethod
	private extern function __cpu_info():nvim.helper.Multireturn<Null<lua.Table<Int, nvim.type.uv.cpu_info.CpuInfo>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns information about the CPU(s) on the system as a table of tables for each
		 CPU found.
		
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
	inline public function cpu_info():nvim.helper.Multireturn.Return3<Null<lua.Table<Int, nvim.type.uv.cpu_info.CpuInfo>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __cpu_info();
	}

	@:native("cpumask_size")
	@:luaDotMethod
	private extern function __cpumask_size():nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the maximum size of the mask used for process/thread affinities, or
		 `ENOTSUP` if affinities are not supported on the current platform.
		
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
	inline public function cpumask_size():nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __cpumask_size();
	}

	@:native("cwd")
	@:luaDotMethod
	private extern function __cwd():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the current working directory.
		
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
	inline public function cwd():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __cwd();
	}

	/**
		 Disables inheritance for file descriptors / handles that this process inherited
		 from its parent. The effect is that child processes spawned by this process
		 don't accidentally inherit these handles.
		
		 It is recommended to call this function as early in your program as possible,
		 before the inherited file descriptors can be closed or duplicated.
		 **Note**:
		 This function works on a best-effort basis: there is no guarantee that
		 libuv can discover all file descriptors that were inherited. In general it does
		 a better job on Windows than it does on Unix.
	**/
	@:luaDotMethod
	extern public function disable_stdio_inheritance():Dynamic;

	@:native("exepath")
	@:luaDotMethod
	private extern function __exepath():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the executable path.
		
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
	inline public function exepath():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __exepath();
	}

	@:native("fileno")
	@:luaDotMethod
	private extern function __fileno(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function fileno(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __fileno(handle);
	}

	@:native("fs_access")
	@:luaDotMethod
	@:overload(function (path:String, mode:String, callback:(?err:String, ?permission:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_access(path:String, mode:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `access(2)` on Unix. Windows uses `GetFileAttributesW()`. Access
		 `mode` can be an integer or a string containing `"R"` or `"W"` or `"X"`.
		 Returns `true` or `false` indicating access permission.
		
		@*param* `mode` — (a combination of the `'r'`, `'w'` and `'x'` characters denoting the symbolic mode as per `chmod(1)`)
		
		---
		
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
	inline public function fs_access(path:String, mode:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_access(path, mode);
	}

	@:native("fs_chmod")
	@:luaDotMethod
	@:overload(function (path:String, mode:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_chmod(path:String, mode:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `chmod(2)`.
		
		@*param* `mode` — (octal `chmod(1)` mode, e.g. `tonumber('644', 8)`)
		
		---
		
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
	inline public function fs_chmod(path:String, mode:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_chmod(path, mode);
	}

	@:native("fs_chown")
	@:luaDotMethod
	@:overload(function (path:String, uid:Int, gid:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_chown(path:String, uid:Int, gid:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `chown(2)`.
		
		---
		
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
	inline public function fs_chown(path:String, uid:Int, gid:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_chown(path, uid, gid);
	}

	@:native("fs_close")
	@:luaDotMethod
	@:overload(function (fd:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_close(fd:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `close(2)`.
		
		---
		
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
	inline public function fs_close(fd:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_close(fd);
	}

	@:native("fs_closedir")
	@:luaDotMethod
	@:overload(function (dir:nvim.type.uv.LuvDirT, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_closedir(dir:nvim.type.uv.LuvDirT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Closes a directory stream returned by a successful `uv.fs_opendir()` call.
		
		---
		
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
	inline public function fs_closedir(dir:nvim.type.uv.LuvDirT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final dir:nvim.helper.Native.LuaObject<nvim.type.uv.LuvDirT> = dir;
		return __fs_closedir(dir);
	}

	@:native("fs_copyfile")
	@:luaDotMethod
	@:overload(function (path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, nvim.type.uv.fs_copyfile.Flags>, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_copyfile(path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, nvim.type.uv.fs_copyfile.Flags>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Copies a file from path to new_path. If the `flags` parameter is omitted, then the 3rd parameter will be treated as the `callback`.
		
		---
		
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
	inline public function fs_copyfile(path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, nvim.type.uv.fs_copyfile.Flags>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_copyfile(path, new_path, flags);
	}

	@:native("fs_event_getpath")
	@:luaDotMethod
	private extern function __fs_event_getpath(fs_event:nvim.type.uv.UvFsEventT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the path being monitored by the handle.
		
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
	inline public function fs_event_getpath(fs_event:nvim.type.uv.UvFsEventT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_event:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsEventT> = fs_event;
		return __fs_event_getpath(fs_event);
	}

	@:native("fs_event_start")
	@:luaDotMethod
	private extern function __fs_event_start(fs_event:nvim.type.uv.UvFsEventT, path:String, flags:nvim.type.uv.fs_event_start.Flags, callback:nvim.type.uv.fs_event_start.Callback):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the handle with the given callback, which will watch the specified path
		 for changes.
		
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
	inline public function fs_event_start(fs_event:nvim.type.uv.UvFsEventT, path:String, flags:nvim.type.uv.fs_event_start.Flags, callback:nvim.type.uv.fs_event_start.Callback):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_event:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsEventT> = fs_event;
		final flags:nvim.helper.Native.LuaObject<nvim.type.uv.fs_event_start.Flags> = flags;
		final callback:nvim.helper.Native.LuaObject<nvim.type.uv.fs_event_start.Callback> = callback;
		return __fs_event_start(fs_event, path, flags, callback);
	}

	@:native("fs_event_stop")
	@:luaDotMethod
	private extern function __fs_event_stop(fs_event:nvim.type.uv.UvFsEventT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function fs_event_stop(fs_event:nvim.type.uv.UvFsEventT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_event:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsEventT> = fs_event;
		return __fs_event_stop(fs_event);
	}

	@:native("fs_fchmod")
	@:luaDotMethod
	@:overload(function (fd:Int, mode:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_fchmod(fd:Int, mode:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `fchmod(2)`.
		
		---
		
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
	inline public function fs_fchmod(fd:Int, mode:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_fchmod(fd, mode);
	}

	@:native("fs_fchown")
	@:luaDotMethod
	@:overload(function (fd:Int, uid:Int, gid:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_fchown(fd:Int, uid:Int, gid:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `fchown(2)`.
		
		---
		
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
	inline public function fs_fchown(fd:Int, uid:Int, gid:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_fchown(fd, uid, gid);
	}

	@:native("fs_fdatasync")
	@:luaDotMethod
	@:overload(function (fd:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_fdatasync(fd:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `fdatasync(2)`.
		
		---
		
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
	inline public function fs_fdatasync(fd:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_fdatasync(fd);
	}

	@:native("fs_fstat")
	@:luaDotMethod
	@:overload(function (fd:Int, callback:(?err:String, ?stat:nvim.type.uv.fs_stat.Result) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_fstat(fd:Int):nvim.helper.Multireturn<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `fstat(2)`.
		
		---
		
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
	inline public function fs_fstat(fd:Int):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_fstat(fd);
	}

	@:native("fs_fsync")
	@:luaDotMethod
	@:overload(function (fd:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_fsync(fd:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `fsync(2)`.
		
		---
		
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
	inline public function fs_fsync(fd:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_fsync(fd);
	}

	@:native("fs_ftruncate")
	@:luaDotMethod
	@:overload(function (fd:Int, offset:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_ftruncate(fd:Int, offset:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `ftruncate(2)`.
		
		---
		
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
	inline public function fs_ftruncate(fd:Int, offset:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_ftruncate(fd, offset);
	}

	@:native("fs_futime")
	@:luaDotMethod
	@:overload(function (fd:Int, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_futime(fd:Int, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `futimes(3)`.
		
		 See [Constants][] for supported FS Modification Time constants.
		
		 Passing `"now"` or `uv.constants.FS_UTIME_NOW` as the atime or mtime sets the timestamp to the
		 current time.
		
		 Passing `nil`, `"omit"`, or `uv.constants.FS_UTIME_OMIT` as the atime or mtime leaves the timestamp
		 untouched.
		
		---
		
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
	inline public function fs_futime(fd:Int, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_futime(fd, atime, mtime);
	}

	@:native("fs_lchown")
	@:luaDotMethod
	@:overload(function (fd:Int, uid:Int, gid:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_lchown(fd:Int, uid:Int, gid:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `lchown(2)`.
		
		---
		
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
	inline public function fs_lchown(fd:Int, uid:Int, gid:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_lchown(fd, uid, gid);
	}

	@:native("fs_link")
	@:luaDotMethod
	@:overload(function (path:String, new_path:String, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_link(path:String, new_path:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `link(2)`.
		
		---
		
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
	inline public function fs_link(path:String, new_path:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_link(path, new_path);
	}

	@:native("fs_lstat")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?stat:nvim.type.uv.fs_stat.Result) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_lstat(path:String):nvim.helper.Multireturn<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `lstat(2)`.
		
		---
		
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
	inline public function fs_lstat(path:String):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_lstat(path);
	}

	@:native("fs_lutime")
	@:luaDotMethod
	@:overload(function (path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_lutime(path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `lutimes(3)`.
		
		 See [Constants][] for supported FS Modification Time constants.
		
		 Passing `"now"` or `uv.constants.FS_UTIME_NOW` as the atime or mtime sets the timestamp to the
		 current time.
		
		 Passing `nil`, `"omit"`, or `uv.constants.FS_UTIME_OMIT` as the atime or mtime leaves the timestamp
		 untouched.
		
		---
		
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
	inline public function fs_lutime(path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_lutime(path, atime, mtime);
	}

	@:native("fs_mkdir")
	@:luaDotMethod
	@:overload(function (path:String, mode:Int, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_mkdir(path:String, mode:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `mkdir(2)`.
		
		@*param* `mode` — (octal `chmod(1)` mode, e.g. `tonumber('755', 8)`)
		
		---
		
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
	inline public function fs_mkdir(path:String, mode:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_mkdir(path, mode);
	}

	@:native("fs_mkdtemp")
	@:luaDotMethod
	@:overload(function (template:String, callback:(?err:String, ?path:String) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_mkdtemp(template:String):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `mkdtemp(3)`.
		
		---
		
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
	inline public function fs_mkdtemp(template:String):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_mkdtemp(template);
	}

	@:native("fs_mkstemp")
	@:luaDotMethod
	@:overload(function (template:String, callback:nvim.type.uv.fs_mkstemp.Callback) : nvim.type.uv.UvFsT {})
	private extern function __fs_mkstemp(template:String):nvim.helper.Multireturn<Null<Int>, String, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `mkstemp(3)`. Returns a temporary file handle and filename.
		
		---
		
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
	inline public function fs_mkstemp(template:String):nvim.helper.Multireturn.Return3<Null<Int>, String, Null<nvim.type.uv.ErrorName>> {
		return __fs_mkstemp(template);
	}

	@:native("fs_open")
	@:luaDotMethod
	@:overload(function (path:String, flags:haxe.extern.EitherType<String, Int>, mode:Int, callback:(?err:String, ?fd:Int) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_open(path:String, flags:haxe.extern.EitherType<String, Int>, mode:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `open(2)`. Access `flags` may be an integer or one of: `"r"`,
		 `"rs"`, `"sr"`, `"r+"`, `"rs+"`, `"sr+"`, `"w"`, `"wx"`, `"xw"`, `"w+"`,
		 `"wx+"`, `"xw+"`, `"a"`, `"ax"`, `"xa"`, `"a+"`, `"ax+"`, or "`xa+`".
		 **Note**:
		 On Windows, libuv uses `CreateFileW` and thus the file is always
		 opened in binary mode. Because of this, the `O_BINARY` and `O_TEXT` flags are
		 not supported.
		
		@*param* `mode` — (octal `chmod(1)` mode, e.g. `tonumber('644', 8)`)
		
		---
		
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
	inline public function fs_open(path:String, flags:haxe.extern.EitherType<String, Int>, mode:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_open(path, flags, mode);
	}

	@:native("fs_opendir")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?dir:nvim.type.uv.LuvDirT) -> Dynamic, ?entries:Int) : nvim.type.uv.UvFsT {})
	private extern function __fs_opendir(path:String, ?callback:Void, ?entries:Int):nvim.helper.Multireturn<Null<nvim.type.uv.LuvDirT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Opens path as a directory stream. Returns a handle that the user can pass to
		 `uv.fs_readdir()`. The `entries` parameter defines the maximum number of entries
		 that should be returned by each call to `uv.fs_readdir()`.
		
		@*param* `callback` — (async if provided, sync if `nil`)
		
		---
		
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
	inline public function fs_opendir(path:String, ?callback:Void, ?entries:Int):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.LuvDirT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_opendir(path, callback, entries);
	}

	@:native("fs_poll_getpath")
	@:luaDotMethod
	private extern function __fs_poll_getpath(fs_poll:nvim.type.uv.UvFsPollT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the path being monitored by the handle.
		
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
	inline public function fs_poll_getpath(fs_poll:nvim.type.uv.UvFsPollT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_poll:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsPollT> = fs_poll;
		return __fs_poll_getpath(fs_poll);
	}

	@:native("fs_poll_start")
	@:luaDotMethod
	private extern function __fs_poll_start(fs_poll:nvim.type.uv.UvFsPollT, path:String, interval:Int, callback:nvim.type.uv.fs_poll_start.Callback):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Check the file at `path` for changes every `interval` milliseconds.
		
		 **Note:** For maximum portability, use multi-second intervals. Sub-second
		 intervals will not detect all changes on many file systems.
		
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
	inline public function fs_poll_start(fs_poll:nvim.type.uv.UvFsPollT, path:String, interval:Int, callback:nvim.type.uv.fs_poll_start.Callback):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_poll:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsPollT> = fs_poll;
		final callback:nvim.helper.Native.LuaObject<nvim.type.uv.fs_poll_start.Callback> = callback;
		return __fs_poll_start(fs_poll, path, interval, callback);
	}

	@:native("fs_poll_stop")
	@:luaDotMethod
	private extern function __fs_poll_stop(fs_poll:nvim.type.uv.UvFsPollT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function fs_poll_stop(fs_poll:nvim.type.uv.UvFsPollT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final fs_poll:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsPollT> = fs_poll;
		return __fs_poll_stop(fs_poll);
	}

	@:native("fs_read")
	@:luaDotMethod
	@:overload(function (fd:Int, size:Int, ?offset:Int, callback:(?err:String, ?data:String) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_read(fd:Int, size:Int, ?offset:Int):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `preadv(2)`. Returns any data. An empty string indicates EOF.
		
		 If `offset` is nil or omitted, it will default to `-1`, which indicates 'use and update the current file offset.'
		
		 **Note:** When `offset` is >= 0, the current file offset will not be updated by the read.
		
		---
		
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
	inline public function fs_read(fd:Int, size:Int, ?offset:Int):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_read(fd, size, offset);
	}

	@:native("fs_readdir")
	@:luaDotMethod
	@:overload(function (dir:nvim.type.uv.LuvDirT, callback:(?err:String, ?entries:lua.Table<Int, { var name : String; var type : String; }>) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_readdir(dir:nvim.type.uv.LuvDirT):nvim.helper.Multireturn<Null<lua.Table<Int, { var name : String; var type : String; }>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Iterates over the directory stream `luv_dir_t` returned by a successful
		 `uv.fs_opendir()` call. A table of data tables is returned where the number
		 of entries `n` is equal to or less than the `entries` parameter used in
		 the associated `uv.fs_opendir()` call.
		
		---
		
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
	inline public function fs_readdir(dir:nvim.type.uv.LuvDirT):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, { var name : String; var type : String; }>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final dir:nvim.helper.Native.LuaObject<nvim.type.uv.LuvDirT> = dir;
		return __fs_readdir(dir);
	}

	@:native("fs_readlink")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?path:String) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_readlink(path:String):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `readlink(2)`.
		
		---
		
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
	inline public function fs_readlink(path:String):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_readlink(path);
	}

	@:native("fs_realpath")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?path:String) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_realpath(path:String):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `realpath(3)`.
		
		---
		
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
	inline public function fs_realpath(path:String):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_realpath(path);
	}

	@:native("fs_rename")
	@:luaDotMethod
	@:overload(function (path:String, new_path:String, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_rename(path:String, new_path:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `rename(2)`.
		
		---
		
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
	inline public function fs_rename(path:String, new_path:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_rename(path, new_path);
	}

	@:native("fs_rmdir")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_rmdir(path:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `rmdir(2)`.
		
		---
		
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
	inline public function fs_rmdir(path:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_rmdir(path);
	}

	@:native("fs_scandir")
	@:luaDotMethod
	private extern function __fs_scandir(path:String, ?callback:(?err:String, ?success:nvim.type.uv.UvFsT) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvFsT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `scandir(3)`, with a slightly different API. Returns a handle that
		 the user can pass to `uv.fs_scandir_next()`.
		
		 **Note:** This function can be used synchronously or asynchronously. The request
		 userdata is always synchronously returned regardless of whether a callback is
		 provided and the same userdata is passed to the callback if it is provided.
		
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
	inline public function fs_scandir(path:String, ?callback:(?err:String, ?success:nvim.type.uv.UvFsT) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvFsT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_scandir(path, callback);
	}

	@:native("fs_scandir_next")
	@:luaDotMethod
	private extern function __fs_scandir_next(fs:nvim.type.uv.UvFsT):nvim.helper.Multireturn<Null<String>, String, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Called on a `uv_fs_t` returned by `uv.fs_scandir()` to get the next directory
		 entry data as a `name, type` pair. When there are no more entries, `nil` is
		 returned.
		
		 **Note:** This function only has a synchronous version. See `uv.fs_opendir` and
		 its related functions for an asynchronous version.
		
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
	inline public function fs_scandir_next(fs:nvim.type.uv.UvFsT):nvim.helper.Multireturn.Return3<Null<String>, String, Null<nvim.type.uv.ErrorName>> {
		final fs:nvim.helper.Native.LuaObject<nvim.type.uv.UvFsT> = fs;
		return __fs_scandir_next(fs);
	}

	@:native("fs_sendfile")
	@:luaDotMethod
	@:overload(function (out_fd:Int, in_fd:Int, in_offset:Int, size:Int, callback:(?err:String, ?bytes:Int) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_sendfile(out_fd:Int, in_fd:Int, in_offset:Int, size:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Limited equivalent to `sendfile(2)`. Returns the number of bytes written.
		
		---
		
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
	inline public function fs_sendfile(out_fd:Int, in_fd:Int, in_offset:Int, size:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_sendfile(out_fd, in_fd, in_offset, size);
	}

	@:native("fs_stat")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?stat:nvim.type.uv.fs_stat.Result) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_stat(path:String):nvim.helper.Multireturn<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `stat(2)`.
		
		---
		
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
	inline public function fs_stat(path:String):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.fs_stat.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_stat(path);
	}

	@:native("fs_statfs")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?stat:nvim.type.uv.fs_statfs.Result) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_statfs(path:String):nvim.helper.Multireturn<Null<nvim.type.uv.fs_statfs.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `statfs(2)`.
		
		---
		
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
	inline public function fs_statfs(path:String):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.fs_statfs.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_statfs(path);
	}

	@:native("fs_symlink")
	@:luaDotMethod
	@:overload(function (path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, { @:optional
var dir : Null<Bool>; @:optional
var junction : Null<Bool>; }>, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_symlink(path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, { @:optional
	var dir : Null<Bool>; @:optional
	var junction : Null<Bool>; }>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `symlink(2)`. If the `flags` parameter is omitted, then the 3rd parameter will be treated as the `callback`.
		
		---
		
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
	inline public function fs_symlink(path:String, new_path:String, ?flags:haxe.extern.EitherType<Int, { @:optional
	var dir : Null<Bool>; @:optional
	var junction : Null<Bool>; }>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_symlink(path, new_path, flags);
	}

	@:native("fs_unlink")
	@:luaDotMethod
	@:overload(function (path:String, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_unlink(path:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `unlink(2)`.
		
		---
		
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
	inline public function fs_unlink(path:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_unlink(path);
	}

	@:native("fs_utime")
	@:luaDotMethod
	@:overload(function (path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>, callback:(?err:String, ?success:Bool) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_utime(path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `utime(2)`.
		
		 See [Constants][] for supported FS Modification Time constants.
		
		 Passing `"now"` or `uv.constants.FS_UTIME_NOW` as the atime or mtime sets the timestamp to the
		 current time.
		
		 Passing `nil`, `"omit"`, or `uv.constants.FS_UTIME_OMIT` as the atime or mtime leaves the timestamp
		 untouched.
		
		---
		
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
	inline public function fs_utime(path:String, ?atime:haxe.extern.EitherType<String, Float>, ?mtime:haxe.extern.EitherType<String, Float>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __fs_utime(path, atime, mtime);
	}

	@:native("fs_write")
	@:luaDotMethod
	@:overload(function (fd:Int, data:nvim.type.uv.Buffer, ?offset:Int, callback:(?err:String, ?bytes:Int) -> Dynamic) : nvim.type.uv.UvFsT {})
	private extern function __fs_write(fd:Int, data:nvim.type.uv.Buffer, ?offset:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `pwritev(2)`. Returns the number of bytes written.
		
		 If `offset` is nil or omitted, it will default to `-1`, which indicates 'use and update the current file offset.'
		
		 **Note:** When `offset` is >= 0, the current file offset will not be updated by the write.
		
		---
		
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
	inline public function fs_write(fd:Int, data:nvim.type.uv.Buffer, ?offset:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __fs_write(fd, data, offset);
	}

	/**
		 Gets the amount of free memory that is still available to the process (in
		 bytes). This differs from `uv.get_free_memory()` in that it takes into account
		 any limits imposed by the OS. If there is no such constraint, or the constraint
		 is unknown, the amount returned will be identical to `uv.get_free_memory()`.
	**/
	@:luaDotMethod
	extern public function get_available_memory():Float;

	/**
		 Gets the amount of memory available to the process in bytes based on limits
		 imposed by the OS. If there is no such constraint, or the constraint is unknown,
		 0 is returned. Note that it is not unusual for this value to be less than or
		 greater than the total system memory.
	**/
	@:luaDotMethod
	extern public function get_constrained_memory():Float;

	/**
		 Returns the current free system memory in bytes.
	**/
	@:luaDotMethod
	extern public function get_free_memory():Float;

	@:native("get_process_title")
	@:luaDotMethod
	private extern function __get_process_title():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the title of the current process.
		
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
	inline public function get_process_title():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __get_process_title();
	}

	/**
		 Returns the current total system memory in bytes.
	**/
	@:luaDotMethod
	extern public function get_total_memory():Float;

	@:native("getaddrinfo")
	@:luaDotMethod
	@:overload(function (?host:String, ?service:String, ?hints:nvim.type.uv.getaddrinfo.Hints, callback:(?err:String, ?addresses:lua.Table<Int, nvim.type.uv.Address>) -> Dynamic) : nvim.helper.Multireturn<Null<nvim.type.uv.UvGetaddrinfoT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing> {})
	private extern function __getaddrinfo(?host:String, ?service:String, ?hints:nvim.type.uv.getaddrinfo.Hints):nvim.helper.Multireturn<Null<lua.Table<Int, nvim.type.uv.Address>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `getaddrinfo(3)`. Either `node` or `service` may be `nil` but not
		 both.
		
		 See [Constants][] for supported address `family` input and output values.
		
		 See [Constants][] for supported `socktype` input and output values.
		
		 When `protocol` is set to 0 or nil, it will be automatically chosen based on the
		 socket's domain and type. When `protocol` is specified as a string, it will be
		 looked up using the `getprotobyname(3)` function. Examples: `"ip"`, `"icmp"`,
		 `"tcp"`, `"udp"`, etc.
		
		---
		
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
	inline public function getaddrinfo(?host:String, ?service:String, ?hints:nvim.type.uv.getaddrinfo.Hints):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, nvim.type.uv.Address>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final hints:nvim.helper.Native.LuaObject<nvim.type.uv.getaddrinfo.Hints> = hints;
		return __getaddrinfo(host, service, hints);
	}

	/**
		 Returns the group ID of the process.
		 **Note**:
		 This is not a libuv function and is not supported on Windows.
	**/
	@:luaDotMethod
	extern public function getgid():Int;

	@:native("getnameinfo")
	@:luaDotMethod
	@:overload(function (address:nvim.type.uv.getnameinfo.Address, callback:nvim.type.uv.getnameinfo.Callback) : nvim.helper.Multireturn<Null<nvim.type.uv.UvGetnameinfoT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing> {})
	private extern function __getnameinfo(address:nvim.type.uv.getnameinfo.Address):nvim.helper.Multireturn<Null<String>, String, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Equivalent to `getnameinfo(3)`.
		
		 See [Constants][] for supported address `family` input values.
		
		---
		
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
	inline public function getnameinfo(address:nvim.type.uv.getnameinfo.Address):nvim.helper.Multireturn.Return3<Null<String>, String, Null<nvim.type.uv.ErrorName>> {
		final address:nvim.helper.Native.LuaObject<nvim.type.uv.getnameinfo.Address> = address;
		return __getnameinfo(address);
	}

	@:luaDotMethod
	@:deprecated
	extern public function getpid():Int;

	@:native("getrusage")
	@:luaDotMethod
	private extern function __getrusage():nvim.helper.Multireturn<Null<nvim.type.uv.getrusage.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the resource usage.
		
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
	inline public function getrusage():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.getrusage.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __getrusage();
	}

	@:native("getrusage_thread")
	@:luaDotMethod
	private extern function __getrusage_thread():nvim.helper.Multireturn<Null<nvim.type.uv.getrusage.Result>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the resource usage measures for the calling thread.
		
		 **Note** Not supported on all platforms. May return `ENOTSUP`.
		 On macOS and Windows not all fields are set (the unsupported fields are filled
		 with zeroes).
		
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
	inline public function getrusage_thread():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.getrusage.Result>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __getrusage_thread();
	}

	@:native("gettimeofday")
	@:luaDotMethod
	private extern function __gettimeofday():nvim.helper.Multireturn<Null<Int>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Cross-platform implementation of `gettimeofday(2)`. Returns the seconds and
		 microseconds of a unix time as a pair.
		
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
	inline public function gettimeofday():nvim.helper.Multireturn.Return3<Null<Int>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>> {
		return __gettimeofday();
	}

	/**
		 Returns the user ID of the process.
		 **Note**:
		 This is not a libuv function and is not supported on Windows.
	**/
	@:luaDotMethod
	extern public function getuid():Int;

	/**
		 Used to detect what type of stream should be used with a given file
		 descriptor `fd`. Usually this will be used during initialization to guess the
		 type of the stdio streams.
	**/
	@:luaDotMethod
	extern public function guess_handle(fd:Int):String;

	@:native("handle_get_type")
	@:luaDotMethod
	private extern function __handle_get_type(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<String, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the name of the struct for a given handle (e.g. `"pipe"` for `uv_pipe_t`)
		 and the libuv enum integer for the handle's type (`uv_handle_type`).
	**/
	inline public function handle_get_type(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return2<String, Int> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __handle_get_type(handle);
	}

	@:native("has_ref")
	@:luaDotMethod
	private extern function __has_ref(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function has_ref(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __has_ref(handle);
	}

	/**
		 Returns a current high-resolution time in nanoseconds as a number. This is
		 relative to an arbitrary time in the past. It is not related to the time of day
		 and therefore not subject to clock drift. The primary use is for measuring
		 time between intervals.
	**/
	@:luaDotMethod
	extern public function hrtime():Int;

	@:native("idle_start")
	@:luaDotMethod
	private extern function __idle_start(idle:nvim.type.uv.UvIdleT, callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the handle with the given callback.
		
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
	inline public function idle_start(idle:nvim.type.uv.UvIdleT, callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final idle:nvim.helper.Native.LuaObject<nvim.type.uv.UvIdleT> = idle;
		return __idle_start(idle, callback);
	}

	@:native("idle_stop")
	@:luaDotMethod
	private extern function __idle_stop(idle:nvim.type.uv.UvIdleT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function idle_stop(idle:nvim.type.uv.UvIdleT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final idle:nvim.helper.Native.LuaObject<nvim.type.uv.UvIdleT> = idle;
		return __idle_stop(idle);
	}

	@:native("if_indextoiid")
	@:luaDotMethod
	private extern function __if_indextoiid(ifindex:Int):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Retrieves a network interface identifier suitable for use in an IPv6 scoped
		 address. On Windows, returns the numeric `ifindex` as a string. On all other
		 platforms, `uv.if_indextoname()` is used.
		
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
	inline public function if_indextoiid(ifindex:Int):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __if_indextoiid(ifindex);
	}

	@:native("if_indextoname")
	@:luaDotMethod
	private extern function __if_indextoname(ifindex:Int):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 IPv6-capable implementation of `if_indextoname(3)`.
		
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
	inline public function if_indextoname(ifindex:Int):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __if_indextoname(ifindex);
	}

	@:native("interface_addresses")
	@:luaDotMethod
	private extern function __interface_addresses():nvim.helper.Multireturn<Null<lua.Table<String, nvim.type.uv.interface_addresses.Addresses>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns address information about the network interfaces on the system in a
		 table. Each table key is the name of the interface while each associated value
		 is an array of address information where fields are `ip`, `family`, `netmask`,
		 `internal`, and `mac`.
		
		 See [Constants][] for supported address `family` output values.
		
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
	inline public function interface_addresses():nvim.helper.Multireturn.Return3<Null<lua.Table<String, nvim.type.uv.interface_addresses.Addresses>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __interface_addresses();
	}

	@:native("is_active")
	@:luaDotMethod
	private extern function __is_active(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function is_active(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __is_active(handle);
	}

	@:native("is_closing")
	@:luaDotMethod
	private extern function __is_closing(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function is_closing(handle:nvim.type.uv.UvHandleT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __is_closing(handle);
	}

	@:native("is_readable")
	@:luaDotMethod
	private extern function __is_readable(stream:nvim.type.uv.UvStreamT):Bool;

	/**
		 Returns `true` if the stream is readable, `false` otherwise.
	**/
	inline public function is_readable(stream:nvim.type.uv.UvStreamT):Bool {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __is_readable(stream);
	}

	@:native("is_writable")
	@:luaDotMethod
	private extern function __is_writable(stream:nvim.type.uv.UvStreamT):Bool;

	/**
		 Returns `true` if the stream is writable, `false` otherwise.
	**/
	inline public function is_writable(stream:nvim.type.uv.UvStreamT):Bool {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __is_writable(stream);
	}

	@:native("kill")
	@:luaDotMethod
	private extern function __kill(pid:Int, ?signame:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sends the specified signal to the given PID. Check the documentation on
		 `uv_signal_t` for signal support, specially on Windows.
		
		 See [Constants][] for supported `signame` input values.
		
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
	inline public function kill(pid:Int, ?signame:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __kill(pid, signame);
	}

	@:native("listen")
	@:luaDotMethod
	private extern function __listen(stream:nvim.type.uv.UvStreamT, backlog:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start listening for incoming connections. `backlog` indicates the number of
		 connections the kernel might queue, same as `listen(2)`. When a new incoming
		 connection is received the callback is called.
		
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
	inline public function listen(stream:nvim.type.uv.UvStreamT, backlog:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __listen(stream, backlog, callback);
	}

	@:native("loadavg")
	@:luaDotMethod
	private extern function __loadavg():nvim.helper.Multireturn<Float, Float, Float, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the load average as a triad. Not supported on Windows.
	**/
	inline public function loadavg():nvim.helper.Multireturn.Return3<Float, Float, Float> {
		return __loadavg();
	}

	@:native("loop_alive")
	@:luaDotMethod
	private extern function __loop_alive():nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns `true` if there are referenced active handles, active requests, or
		 closing handles in the loop; otherwise, `false`.
		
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
	inline public function loop_alive():nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __loop_alive();
	}

	@:native("loop_close")
	@:luaDotMethod
	private extern function __loop_close():nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Closes all internal loop resources. In normal execution, the loop will
		 automatically be closed when it is garbage collected by Lua, so it is not
		 necessary to explicitly call `loop_close()`. Call this function only after the
		 loop has finished executing and all open handles and requests have been closed,
		 or it will return `EBUSY`.
		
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
	inline public function loop_close():nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __loop_close();
	}

	@:native("loop_configure")
	@:luaDotMethod
	private extern function __loop_configure(option:String, ___:haxe.Rest<Any>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set additional loop options. You should normally call this before the first call
		 to uv_run() unless mentioned otherwise.
		
		 Supported options:
		
		   - `"block_signal"`: Block a signal when polling for new events. The second argument
		   to loop_configure() is the signal name (as a lowercase string) or the signal number.
		   This operation is currently only implemented for `"sigprof"` signals, to suppress
		   unnecessary wakeups when using a sampling profiler. Requesting other signals will
		   fail with `EINVAL`.
		   - `"metrics_idle_time"`: Accumulate the amount of idle time the event loop spends
		   in the event provider. This option is necessary to use `metrics_idle_time()`.
		
		 An example of a valid call to this function is:
		
		 ```lua
		 uv.loop_configure("block_signal", "sigprof")
		 ```
		 **Note**:
		 Be prepared to handle the `ENOSYS` error; it means the loop option is
		 not supported by the platform.
		
		@*param* `...` — depends on `option`
		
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
	inline public function loop_configure(option:String, ___:haxe.Rest<Any>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __loop_configure(option, ...___);
	}

	/**
		 If the loop is running, returns a string indicating the mode in use. If the loop
		 is not running, `nil` is returned instead.
	**/
	@:luaDotMethod
	extern public function loop_mode():Null<String>;

	/**
		 Retrieve the amount of time the event loop has been idle in the kernel’s event
		 provider (e.g. `epoll_wait`). The call is thread safe.
		
		 The return value is the accumulated time spent idle in the kernel’s event
		 provider starting from when the [`uv_loop_t`][] was configured to collect the idle time.
		
		 **Note:** The event loop will not begin accumulating the event provider’s idle
		 time until calling `loop_configure` with `"metrics_idle_time"`.
	**/
	@:luaDotMethod
	extern public function metrics_idle_time():Float;

	/**
		 Get the metrics table from current set of event loop metrics. It is recommended
		 to retrieve these metrics in a `prepare` callback (see `uv.new_prepare`,
		 `uv.prepare_start`) in order to make sure there are no inconsistencies with the
		 metrics counters.
	**/
	@:luaDotMethod
	extern public function metrics_info():nvim.type.uv.metrics_info.Info;

	@:native("new_async")
	@:luaDotMethod
	private extern function __new_async(callback:(___:haxe.Rest<nvim.type.uv.Threadargs>) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvAsyncT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_async_t`. Returns the Lua userdata wrapping
		 it.
		 **Note**:
		 Unlike other handle initialization functions, this immediately starts
		 the handle.
		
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
	inline public function new_async(callback:(___:haxe.Rest<nvim.type.uv.Threadargs>) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvAsyncT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_async(callback);
	}

	/**
		 Creates and initializes a new `uv_check_t`. Returns the Lua userdata wrapping
		 it.
	**/
	@:luaDotMethod
	extern public function new_check():nvim.type.uv.UvCheckT;

	@:native("new_fs_event")
	@:luaDotMethod
	private extern function __new_fs_event():nvim.helper.Multireturn<Null<nvim.type.uv.UvFsEventT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_fs_event_t`. Returns the Lua userdata wrapping
		 it.
		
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
	inline public function new_fs_event():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvFsEventT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_fs_event();
	}

	@:native("new_fs_poll")
	@:luaDotMethod
	private extern function __new_fs_poll():nvim.helper.Multireturn<Null<nvim.type.uv.UvFsPollT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_fs_poll_t`. Returns the Lua userdata wrapping
		 it.
		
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
	inline public function new_fs_poll():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvFsPollT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_fs_poll();
	}

	/**
		 Creates and initializes a new `uv_idle_t`. Returns the Lua userdata wrapping
		 it.
	**/
	@:luaDotMethod
	extern public function new_idle():nvim.type.uv.UvIdleT;

	@:native("new_pipe")
	@:luaDotMethod
	private extern function __new_pipe(?ipc:Bool):nvim.helper.Multireturn<Null<nvim.type.uv.UvPipeT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_pipe_t`. Returns the Lua userdata wrapping
		 it. The `ipc` argument is a boolean to indicate if this pipe will be used for
		 handle passing between processes.
		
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
	inline public function new_pipe(?ipc:Bool):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvPipeT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_pipe(ipc);
	}

	@:native("new_poll")
	@:luaDotMethod
	private extern function __new_poll(fd:Int):nvim.helper.Multireturn<Null<nvim.type.uv.UvPollT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Initialize the handle using a file descriptor.
		
		 The file descriptor is set to non-blocking mode.
		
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
	inline public function new_poll(fd:Int):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvPollT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_poll(fd);
	}

	/**
		 Creates and initializes a new `uv_prepare_t`. Returns the Lua userdata wrapping
		 it.
	**/
	@:luaDotMethod
	extern public function new_prepare():nvim.type.uv.UvPrepareT;

	@:native("new_sem")
	@:luaDotMethod
	private extern function __new_sem(?value:Int):nvim.helper.Multireturn<Null<nvim.type.uv.LuvSemT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates a new semaphore with the specified initial value. A semaphore is safe to
		 share across threads. It represents an unsigned integer value that can incremented
		 and decremented atomically but any attempt to make it negative will "wait" until
		 the value can be decremented by another thread incrementing it.
		
		 The initial value must be a non-negative integer.
		 **Note**:
		 A semaphore must be shared between threads, any `uv.sem_wait()` on a single thread that blocks will deadlock.
		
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
	inline public function new_sem(?value:Int):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.LuvSemT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_sem(value);
	}

	@:native("new_signal")
	@:luaDotMethod
	private extern function __new_signal():nvim.helper.Multireturn<Null<nvim.type.uv.UvSignalT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_signal_t`. Returns the Lua userdata wrapping
		 it.
		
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
	inline public function new_signal():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvSignalT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_signal();
	}

	@:native("new_socket_poll")
	@:luaDotMethod
	private extern function __new_socket_poll(fd:Int):nvim.helper.Multireturn<Null<nvim.type.uv.UvPollT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Initialize the handle using a socket descriptor. On Unix this is identical to
		 `uv.new_poll()`. On windows it takes a SOCKET handle.
		
		 The socket is set to non-blocking mode.
		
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
	inline public function new_socket_poll(fd:Int):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvPollT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_socket_poll(fd);
	}

	@:native("new_tcp")
	@:luaDotMethod
	private extern function __new_tcp(?flags:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn<Null<nvim.type.uv.UvTcpT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_tcp_t`. Returns the Lua userdata wrapping it.
		
		 If set, `flags` must be a valid address family. See [Constants][] for supported
		 address family input values.
		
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
	inline public function new_tcp(?flags:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvTcpT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_tcp(flags);
	}

	@:native("new_thread")
	@:luaDotMethod
	private extern function __new_thread(?options:{ @:optional
	var stack_size : Null<Int>; }, entry:haxe.extern.EitherType<String, haxe.Constraints.Function>, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn<Null<nvim.type.uv.LuvThreadT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a `luv_thread_t` (not `uv_thread_t`). Returns the Lua
		 userdata wrapping it and asynchronously executes `entry`, which can be either
		 a Lua function or a string containing Lua code or bytecode dumped from a function. Additional arguments `...`
		 are passed to the `entry` function and an optional `options` table may be
		 provided. Currently accepted `option` fields are `stack_size`.
		 **Note**:
		 unsafe, please make sure the thread end of life before Lua state close.
		
		@*param* `...` — passed to `entry`
		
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
	inline public function new_thread(?options:{ @:optional
	var stack_size : Null<Int>; }, entry:haxe.extern.EitherType<String, haxe.Constraints.Function>, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.LuvThreadT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final options:nvim.helper.Native.LuaObject<{ @:optional
var stack_size : Null<Int>; }> = options;
		return __new_thread(options, entry, ...___);
	}

	@:native("new_timer")
	@:luaDotMethod
	private extern function __new_timer():nvim.helper.Multireturn<Null<nvim.type.uv.UvTimerT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_timer_t`. Returns the Lua userdata wrapping
		 it.
		 Example
		 ```lua
		 -- Creating a simple setTimeout wrapper
		 local function setTimeout(timeout, callback)
		   local timer = uv.new_timer()
		   timer:start(timeout, 0, function ()
		     timer:stop()
		     timer:close()
		     callback()
		   end)
		   return timer
		 end
		
		 -- Creating a simple setInterval wrapper
		 local function setInterval(interval, callback)
		   local timer = uv.new_timer()
		   timer:start(interval, interval, function ()
		     callback()
		   end)
		   return timer
		 end
		
		 -- And clearInterval
		 local function clearInterval(timer)
		   timer:stop()
		   timer:close()
		 end
		 ```
		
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
	inline public function new_timer():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvTimerT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_timer();
	}

	@:native("new_tty")
	@:luaDotMethod
	private extern function __new_tty(fd:Int, readable:Bool):nvim.helper.Multireturn<Null<nvim.type.uv.UvTtyT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Initialize a new TTY stream with the given file descriptor. Usually the file
		 descriptor will be:
		
		  - 0 - stdin
		  - 1 - stdout
		  - 2 - stderr
		
		 On Unix this function will determine the path of the fd of the terminal using
		 ttyname_r(3), open it, and use it if the passed file descriptor refers to a TTY.
		 This lets libuv put the tty in non-blocking mode without affecting other
		 processes that share the tty.
		
		 This function is not thread safe on systems that don’t support ioctl TIOCGPTN or TIOCPTYGNAME, for instance OpenBSD and Solaris.
		 **Note**:
		 If reopening the TTY fails, libuv falls back to blocking writes.
		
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
	inline public function new_tty(fd:Int, readable:Bool):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvTtyT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __new_tty(fd, readable);
	}

	@:native("new_udp")
	@:luaDotMethod
	private extern function __new_udp(?flags:{ @:optional
	var family : Null<String>; @:optional
	var mmsgs : Null<Int>; }):nvim.helper.Multireturn<Null<nvim.type.uv.UvUdpT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Creates and initializes a new `uv_udp_t`. Returns the Lua userdata wrapping
		 it. The actual socket is created lazily.
		
		 See [Constants][] for supported address `family` input values.
		
		 When specified, `mmsgs` determines the number of messages able to be received
		 at one time via `recvmmsg(2)` (the allocated buffer will be sized to be able
		 to fit the specified number of max size dgrams). Only has an effect on
		 platforms that support `recvmmsg(2)`.
		
		 **Note:** For backwards compatibility reasons, `flags` can also be a string or
		 integer. When it is a string, it will be treated like the `family` key above.
		 When it is an integer, it will be used directly as the `flags` parameter when
		 calling `uv_udp_init_ex`.
		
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
	inline public function new_udp(?flags:{ @:optional
	var family : Null<String>; @:optional
	var mmsgs : Null<Int>; }):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvUdpT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final flags:nvim.helper.Native.LuaObject<{ @:optional
var family : Null<String>; @:optional
var mmsgs : Null<Int>; }> = flags;
		return __new_udp(flags);
	}

	/**
		 Creates and initializes a new `luv_work_ctx_t` (not `uv_work_t`).
		 `work_callback` is a Lua function or a string containing Lua code or bytecode dumped from a function.
		 Returns the Lua userdata wrapping it.
	**/
	@:luaDotMethod
	extern public function new_work(work_callback:haxe.extern.EitherType<String, (___:haxe.Rest<nvim.type.uv.Threadargs>) -> Dynamic>, after_work_callback:(___:haxe.Rest<nvim.type.uv.Threadargs>) -> Dynamic):nvim.type.uv.LuvWorkCtxT;

	/**
		 Returns the current timestamp in milliseconds. The timestamp is cached at the
		 start of the event loop tick, see `uv.update_time()` for details and rationale.
		
		 The timestamp increases monotonically from some arbitrary point in time. Don't
		 make assumptions about the starting point, you will only get disappointed.
		 **Note**:
		 Use `uv.hrtime()` if you need sub-millisecond granularity.
	**/
	@:luaDotMethod
	extern public function now():Int;

	/**
		 Returns all environmental variables as a dynamic table of names associated with
		 their corresponding values.
		 **Warning**:
		 This function is not thread-safe.
	**/
	@:luaDotMethod
	extern public function os_environ():lua.Table.AnyTable;

	@:native("os_get_passwd")
	@:luaDotMethod
	private extern function __os_get_passwd():nvim.helper.Multireturn<Null<nvim.type.uv.os_get_passwd.Passwd>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets a subset of the password file entry for the current effective uid (not the
		 real uid). On Windows, `uid`, `gid`, and `shell` are set to `nil`.
		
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
	inline public function os_get_passwd():nvim.helper.Multireturn.Return3<Null<nvim.type.uv.os_get_passwd.Passwd>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_get_passwd();
	}

	@:native("os_getenv")
	@:luaDotMethod
	private extern function __os_getenv(name:String, ?size:Int):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the environment variable specified by `name` as string. The internal
		 buffer size can be set by defining `size`. If omitted, `LUAL_BUFFERSIZE` is
		 used. If the environment variable exceeds the storage available in the internal
		 buffer, `ENOBUFS` is returned. If no matching environment variable exists,
		 `ENOENT` is returned.
		 **Warning**:
		 This function is not thread-safe.
		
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
	inline public function os_getenv(name:String, ?size:Int):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_getenv(name, size);
	}

	/**
		 Returns the hostname.
	**/
	@:luaDotMethod
	extern public function os_gethostname():String;

	/**
		 Returns the current process ID.
	**/
	@:luaDotMethod
	extern public function os_getpid():Float;

	/**
		 Returns the parent process ID.
	**/
	@:luaDotMethod
	extern public function os_getppid():Float;

	@:native("os_getpriority")
	@:luaDotMethod
	private extern function __os_getpriority(pid:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the scheduling priority of the process specified by `pid`.
		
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
	inline public function os_getpriority(pid:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_getpriority(pid);
	}

	@:native("os_homedir")
	@:luaDotMethod
	private extern function __os_homedir():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the home directory.
		 **Warning**:
		 This function is not thread-safe.
		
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
	inline public function os_homedir():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_homedir();
	}

	@:native("os_setenv")
	@:luaDotMethod
	private extern function __os_setenv(name:String, value:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the environmental variable specified by `name` with the string `value`.
		 **Warning**:
		 This function is not thread-safe.
		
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
	inline public function os_setenv(name:String, value:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_setenv(name, value);
	}

	@:native("os_setpriority")
	@:luaDotMethod
	private extern function __os_setpriority(pid:Int, priority:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the scheduling priority of the process specified by `pid`. The `priority`
		 range is between -20 (high priority) and 19 (low priority).
		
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
	inline public function os_setpriority(pid:Int, priority:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_setpriority(pid, priority);
	}

	@:native("os_tmpdir")
	@:luaDotMethod
	private extern function __os_tmpdir():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns a temporary directory.
		 **Warning**:
		 This function is not thread-safe.
		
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
	inline public function os_tmpdir():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_tmpdir();
	}

	/**
		 Returns system information.
	**/
	@:luaDotMethod
	extern public function os_uname():nvim.type.uv.os_uname.Info;

	@:native("os_unsetenv")
	@:luaDotMethod
	private extern function __os_unsetenv(name:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Unsets the environmental variable specified by `name`.
		 **Warning**:
		 This function is not thread-safe.
		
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
	inline public function os_unsetenv(name:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __os_unsetenv(name);
	}

	@:native("pipe")
	@:luaDotMethod
	private extern function __pipe(?read_flags:{ var nonblock : Bool; }, ?write_flags:{ var nonblock : Bool; }):nvim.helper.Multireturn<Null<nvim.type.uv.pipe.Fds>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Create a pair of connected pipe handles. Data may be written to the `write` fd and read from the `read` fd. The resulting handles can be passed to `pipe_open`, used with `spawn`, or for any other purpose.
		
		 Flags:
		  - `nonblock`: Opens the specified socket handle for `OVERLAPPED` or `FIONBIO`/`O_NONBLOCK` I/O usage. This is recommended for handles that will be used by libuv, and not usually recommended otherwise.
		
		 Equivalent to `pipe(2)` with the `O_CLOEXEC` flag set.
		 Example
		 ```lua
		 -- Simple read/write with pipe_open
		 local fds = uv.pipe({nonblock=true}, {nonblock=true})
		
		 local read_pipe = uv.new_pipe()
		 read_pipe:open(fds.read)
		
		 local write_pipe = uv.new_pipe()
		 write_pipe:open(fds.write)
		
		 write_pipe:write("hello")
		 read_pipe:read_start(function(err, chunk)
		   assert(not err, err)
		   print(chunk)
		 end)
		 ```
		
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
	inline public function pipe(?read_flags:{ var nonblock : Bool; }, ?write_flags:{ var nonblock : Bool; }):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.pipe.Fds>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final read_flags:nvim.helper.Native.LuaObject<{ var nonblock : Bool; }> = read_flags;
		final write_flags:nvim.helper.Native.LuaObject<{ var nonblock : Bool; }> = write_flags;
		return __pipe(read_flags, write_flags);
	}

	@:native("pipe_bind")
	@:luaDotMethod
	private extern function __pipe_bind(pipe:nvim.type.uv.UvPipeT, name:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Bind the pipe to a file path (Unix) or a name (Windows).
		 **Note**:
		 Paths on Unix get truncated to sizeof(sockaddr_un.sun_path) bytes,
		 typically between 92 and 108 bytes.
		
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
	inline public function pipe_bind(pipe:nvim.type.uv.UvPipeT, name:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_bind(pipe, name);
	}

	@:native("pipe_bind2")
	@:luaDotMethod
	private extern function __pipe_bind2(pipe:nvim.type.uv.UvPipeT, name:String, ?flags:haxe.extern.EitherType<Int, lua.Table.AnyTable>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Bind the pipe to a file path (Unix) or a name (Windows).
		
		 `Flags`:
		
		 - If `type(flags)` is `number`, it must be `0` or `uv.constants.PIPE_NO_TRUNCATE`.
		 - If `type(flags)` is `table`, it must be `{}` or `{ no_truncate = true|false }`.
		 - If `type(flags)` is `nil`, it use default value `0`.
		 - Returns `EINVAL` for unsupported flags without performing the bind operation.
		
		 Supports Linux abstract namespace sockets. namelen must include the leading '\0' byte but not the trailing nul byte.
		 **Note**:
		 1. Paths on Unix get truncated to sizeof(sockaddr_un.sun_path) bytes,
		 typically between 92 and 108 bytes.
		 2. New in version 1.46.0.
		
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
	inline public function pipe_bind2(pipe:nvim.type.uv.UvPipeT, name:String, ?flags:haxe.extern.EitherType<Int, lua.Table.AnyTable>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_bind2(pipe, name, flags);
	}

	@:native("pipe_chmod")
	@:luaDotMethod
	private extern function __pipe_chmod(pipe:nvim.type.uv.UvPipeT, flags:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Alters pipe permissions, allowing it to be accessed from processes run by different users.
		 Makes the pipe writable or readable by all users. `flags` are: `"r"`, `"w"`, `"rw"`, or `"wr"`
		 where `r` is `READABLE` and `w` is `WRITABLE`. This function is blocking.
		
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
	inline public function pipe_chmod(pipe:nvim.type.uv.UvPipeT, flags:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_chmod(pipe, flags);
	}

	@:native("pipe_connect")
	@:luaDotMethod
	private extern function __pipe_connect(pipe:nvim.type.uv.UvPipeT, name:String, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Connect to the Unix domain socket or the named pipe.
		 **Note**:
		 Paths on Unix get truncated to sizeof(sockaddr_un.sun_path) bytes,
		 typically between 92 and 108 bytes.
		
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
	inline public function pipe_connect(pipe:nvim.type.uv.UvPipeT, name:String, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_connect(pipe, name, callback);
	}

	@:native("pipe_connect2")
	@:luaDotMethod
	private extern function __pipe_connect2(pipe:nvim.type.uv.UvPipeT, name:String, ?flags:haxe.extern.EitherType<Int, lua.Table.AnyTable>, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Connect to the Unix domain socket or the named pipe.
		
		 `Flags`:
		
		 - If `type(flags)` is `number`, it must be `0` or `uv.constants.PIPE_NO_TRUNCATE`.
		 - If `type(flags)` is `table`, it must be `{}` or `{ no_truncate = true|false }`.
		 - If `type(flags)` is `nil`, it use default value `0`.
		 - Returns `EINVAL` for unsupported flags without performing the bind operation.
		
		 Supports Linux abstract namespace sockets. namelen must include the leading nul byte but not the trailing nul byte.
		 **Note**:
		 1. Paths on Unix get truncated to sizeof(sockaddr_un.sun_path) bytes,
		 typically between 92 and 108 bytes.
		 2. New in version 1.46.0.
		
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
	inline public function pipe_connect2(pipe:nvim.type.uv.UvPipeT, name:String, ?flags:haxe.extern.EitherType<Int, lua.Table.AnyTable>, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_connect2(pipe, name, flags, callback);
	}

	@:native("pipe_getpeername")
	@:luaDotMethod
	private extern function __pipe_getpeername(pipe:nvim.type.uv.UvPipeT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the name of the Unix domain socket or the named pipe to which the handle is
		 connected.
		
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
	inline public function pipe_getpeername(pipe:nvim.type.uv.UvPipeT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_getpeername(pipe);
	}

	@:native("pipe_getsockname")
	@:luaDotMethod
	private extern function __pipe_getsockname(pipe:nvim.type.uv.UvPipeT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the name of the Unix domain socket or the named pipe.
		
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
	inline public function pipe_getsockname(pipe:nvim.type.uv.UvPipeT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_getsockname(pipe);
	}

	@:native("pipe_open")
	@:luaDotMethod
	private extern function __pipe_open(pipe:nvim.type.uv.UvPipeT, fd:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Open an existing file descriptor or [`uv_handle_t`][] as a pipe.
		 **Note**:
		 The file descriptor is set to non-blocking mode.
		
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
	inline public function pipe_open(pipe:nvim.type.uv.UvPipeT, fd:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_open(pipe, fd);
	}

	@:native("pipe_pending_count")
	@:luaDotMethod
	private extern function __pipe_pending_count(pipe:nvim.type.uv.UvPipeT):Int;

	/**
		 Returns the pending pipe count for the named pipe.
	**/
	inline public function pipe_pending_count(pipe:nvim.type.uv.UvPipeT):Int {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_pending_count(pipe);
	}

	@:native("pipe_pending_instances")
	@:luaDotMethod
	private extern function __pipe_pending_instances(pipe:nvim.type.uv.UvPipeT, count:Int):Dynamic;

	/**
		 Set the number of pending pipe instance handles when the pipe server is waiting
		 for connections.
		 **Note**:
		 This setting applies to Windows only.
	**/
	inline public function pipe_pending_instances(pipe:nvim.type.uv.UvPipeT, count:Int):Dynamic {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_pending_instances(pipe, count);
	}

	@:native("pipe_pending_type")
	@:luaDotMethod
	private extern function __pipe_pending_type(pipe:nvim.type.uv.UvPipeT):String;

	/**
		 Used to receive handles over IPC pipes.
		
		 First - call `uv.pipe_pending_count()`, if it's > 0 then initialize a handle of
		 the given type, returned by `uv.pipe_pending_type()` and call
		 `uv.accept(pipe, handle)`.
	**/
	inline public function pipe_pending_type(pipe:nvim.type.uv.UvPipeT):String {
		final pipe:nvim.helper.Native.LuaObject<nvim.type.uv.UvPipeT> = pipe;
		return __pipe_pending_type(pipe);
	}

	@:native("poll_start")
	@:luaDotMethod
	private extern function __poll_start(poll:nvim.type.uv.UvPollT, ?events:String, callback:(?err:String, ?events:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Starts polling the file descriptor. `events` are: `"r"`, `"w"`, `"rw"`, `"d"`,
		 `"rd"`, `"wd"`, `"rwd"`, `"p"`, `"rp"`, `"wp"`, `"rwp"`, `"dp"`, `"rdp"`,
		 `"wdp"`, or `"rwdp"` where `r` is `READABLE`, `w` is `WRITABLE`, `d` is
		 `DISCONNECT`, and `p` is `PRIORITIZED`. As soon as an event is detected
		 the callback will be called with status set to 0, and the detected events set on
		 the events field.
		
		 The user should not close the socket while the handle is active. If the user
		 does that anyway, the callback may be called reporting an error status, but this
		 is not guaranteed.
		 **Note**:
		 Calling `uv.poll_start()` on a handle that is already active is fine.
		 Doing so will update the events mask that is being watched for.
		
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
	inline public function poll_start(poll:nvim.type.uv.UvPollT, ?events:String, callback:(?err:String, ?events:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final poll:nvim.helper.Native.LuaObject<nvim.type.uv.UvPollT> = poll;
		return __poll_start(poll, events, callback);
	}

	@:native("poll_stop")
	@:luaDotMethod
	private extern function __poll_stop(poll:nvim.type.uv.UvPollT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop polling the file descriptor, the callback will no longer be called.
		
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
	inline public function poll_stop(poll:nvim.type.uv.UvPollT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final poll:nvim.helper.Native.LuaObject<nvim.type.uv.UvPollT> = poll;
		return __poll_stop(poll);
	}

	@:native("prepare_start")
	@:luaDotMethod
	private extern function __prepare_start(prepare:nvim.type.uv.UvPrepareT, callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the handle with the given callback.
		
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
	inline public function prepare_start(prepare:nvim.type.uv.UvPrepareT, callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final prepare:nvim.helper.Native.LuaObject<nvim.type.uv.UvPrepareT> = prepare;
		return __prepare_start(prepare, callback);
	}

	@:native("prepare_stop")
	@:luaDotMethod
	private extern function __prepare_stop(prepare:nvim.type.uv.UvPrepareT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function prepare_stop(prepare:nvim.type.uv.UvPrepareT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final prepare:nvim.helper.Native.LuaObject<nvim.type.uv.UvPrepareT> = prepare;
		return __prepare_stop(prepare);
	}

	/**
		 The same as `uv.print_all_handles()` except only active handles are printed.
		 **Note**:
		 This is not available on Windows.
		 **Warning**:
		 This function is meant for ad hoc debugging, there are no API/ABI
		 stability guarantees.
	**/
	@:luaDotMethod
	extern public function print_active_handles():Dynamic;

	/**
		 Prints all handles associated with the main loop to stderr. The format is
		 `[flags] handle-type handle-address`. Flags are `R` for referenced, `A` for
		 active and `I` for internal.
		 **Note**:
		 This is not available on Windows.
		 **Warning**:
		 This function is meant for ad hoc debugging, there are no API/ABI
		 stability guarantees.
	**/
	@:luaDotMethod
	extern public function print_all_handles():Dynamic;

	@:native("process_get_pid")
	@:luaDotMethod
	private extern function __process_get_pid(process:nvim.type.uv.UvProcessT):Int;

	/**
		 Returns the handle's pid.
	**/
	inline public function process_get_pid(process:nvim.type.uv.UvProcessT):Int {
		final process:nvim.helper.Native.LuaObject<nvim.type.uv.UvProcessT> = process;
		return __process_get_pid(process);
	}

	@:native("process_kill")
	@:luaDotMethod
	private extern function __process_kill(process:nvim.type.uv.UvProcessT, ?signame:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sends the specified signal to the given process handle. Check the documentation
		 on `uv_signal_t` for signal support, specially on Windows.
		
		 See [Constants][] for supported `signame` input values.
		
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
	inline public function process_kill(process:nvim.type.uv.UvProcessT, ?signame:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final process:nvim.helper.Native.LuaObject<nvim.type.uv.UvProcessT> = process;
		return __process_kill(process, signame);
	}

	@:native("queue_work")
	@:luaDotMethod
	private extern function __queue_work(work_ctx:nvim.type.uv.LuvWorkCtxT, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Queues a work request which will run `work_callback` in a new Lua state in a
		 thread from the threadpool with any additional arguments from `...`. Values
		 returned from `work_callback` are passed to `after_work_callback`, which is
		 called in the main loop thread.
		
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
	inline public function queue_work(work_ctx:nvim.type.uv.LuvWorkCtxT, ___:haxe.Rest<nvim.type.uv.Threadargs>):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final work_ctx:nvim.helper.Native.LuaObject<nvim.type.uv.LuvWorkCtxT> = work_ctx;
		return __queue_work(work_ctx, ...___);
	}

	@:native("random")
	@:luaDotMethod
	@:overload(function (len:Int, ?flags:haxe.extern.EitherType<lua.Table.AnyTable, Int>, callback:(?err:String, ?bytes:String) -> Dynamic) : nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing> {})
	private extern function __random(len:Int, ?flags:haxe.extern.EitherType<lua.Table.AnyTable, Int>):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Fills a string of length `len` with cryptographically strong random bytes
		 acquired from the system CSPRNG. `flags` is reserved for future extension
		 and must currently be `nil` or `0` or `{}`.
		
		 Short reads are not possible. When less than `len` random bytes are available,
		 a non-zero error value is returned or passed to the callback. If the callback
		 is omitted, this function is completed synchronously.
		
		 The synchronous version may block indefinitely when not enough entropy is
		 available. The asynchronous version may not ever finish when the system is
		 low on entropy.
		
		---
		
		```lua
		flags:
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
	inline public function random(len:Int, ?flags:haxe.extern.EitherType<lua.Table.AnyTable, Int>):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __random(len, flags);
	}

	@:native("read_start")
	@:luaDotMethod
	private extern function __read_start(stream:nvim.type.uv.UvStreamT, callback:(?err:String, ?data:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Read data from an incoming stream. The callback will be made several times until
		 there is no more data to read or `uv.read_stop()` is called. When we've reached
		 EOF, `data` will be `nil`.
		 Example
		 ```lua
		 stream:read_start(function (err, chunk)
		   if err then
		     -- handle read error
		   elseif chunk then
		     -- handle data
		   else
		     -- handle disconnect
		   end
		 end)
		 ```
		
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
	inline public function read_start(stream:nvim.type.uv.UvStreamT, callback:(?err:String, ?data:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __read_start(stream, callback);
	}

	@:native("read_stop")
	@:luaDotMethod
	private extern function __read_stop(stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop reading data from the stream. The read callback will no longer be called.
		
		 This function is idempotent and may be safely called on a stopped stream.
		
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
	inline public function read_stop(stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __read_stop(stream);
	}

	@:native("recv_buffer_size")
	@:luaDotMethod
	private extern function __recv_buffer_size(handle:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function recv_buffer_size(handle:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __recv_buffer_size(handle, size);
	}

	@:native("ref")
	@:luaDotMethod
	private extern function __ref(handle:nvim.type.uv.UvHandleT):Dynamic;

	/**
		 Reference the given handle. References are idempotent, that is, if a handle is
		 already referenced calling this function again will have no effect.
	**/
	inline public function ref(handle:nvim.type.uv.UvHandleT):Dynamic {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __ref(handle);
	}

	@:native("req_get_type")
	@:luaDotMethod
	private extern function __req_get_type(req:nvim.type.uv.UvReqT):nvim.helper.Multireturn<String, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the name of the struct for a given request (e.g. `"fs"` for `uv_fs_t`)
		 and the libuv enum integer for the request's type (`uv_req_type`).
	**/
	inline public function req_get_type(req:nvim.type.uv.UvReqT):nvim.helper.Multireturn.Return2<String, Int> {
		final req:nvim.helper.Native.LuaObject<nvim.type.uv.UvReqT> = req;
		return __req_get_type(req);
	}

	@:native("resident_set_memory")
	@:luaDotMethod
	private extern function __resident_set_memory():nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the resident set size (RSS) for the current process.
		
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
	inline public function resident_set_memory():nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __resident_set_memory();
	}

	@:native("run")
	@:luaDotMethod
	private extern function __run(?mode:String):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 This function runs the event loop. It will act differently depending on the
		 specified mode:
		
		   - `"default"`: Runs the event loop until there are no more active and
		   referenced handles or requests. Returns `true` if `uv.stop()` was called and
		   there are still active handles or requests. Returns `false` in all other
		   cases.
		
		   - `"once"`: Poll for I/O once. Note that this function blocks if there are no
		   pending callbacks. Returns `false` when done (no active handles or requests
		   left), or `true` if more callbacks are expected (meaning you should run the
		   event loop again sometime in the future).
		
		   - `"nowait"`: Poll for I/O once but don't block if there are no pending
		   callbacks. Returns `false` if done (no active handles or requests left),
		   or `true` if more callbacks are expected (meaning you should run the event
		   loop again sometime in the future).
		 **Note**:
		 Luvit will implicitly call `uv.run()` after loading user code, but if
		 you use the luv bindings directly, you need to call this after registering
		 your initial set of event callbacks to start the event loop.
		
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
	inline public function run(?mode:String):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __run(mode);
	}

	@:native("sem_post")
	@:luaDotMethod
	private extern function __sem_post(sem:nvim.type.uv.LuvSemT):Dynamic;

	/**
		 Increments (unlocks) a semaphore, if the semaphore's value consequently becomes
		 greater than zero then another thread blocked in a sem_wait call will be woken
		 and proceed to decrement the semaphore.
	**/
	inline public function sem_post(sem:nvim.type.uv.LuvSemT):Dynamic {
		final sem:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = sem;
		return __sem_post(sem);
	}

	@:native("sem_trywait")
	@:luaDotMethod
	private extern function __sem_trywait(sem:nvim.type.uv.LuvSemT):Bool;

	/**
		 The same as `uv.sem_wait()` but returns immediately if the semaphore is not available.
		
		 If the semaphore's value was decremented then `true` is returned, otherwise the semaphore
		 has a value of zero and `false` is returned.
	**/
	inline public function sem_trywait(sem:nvim.type.uv.LuvSemT):Bool {
		final sem:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = sem;
		return __sem_trywait(sem);
	}

	@:native("sem_wait")
	@:luaDotMethod
	private extern function __sem_wait(sem:nvim.type.uv.LuvSemT):Dynamic;

	/**
		 Decrements (locks) a semaphore, if the semaphore's value is greater than zero
		 then the value is decremented and the call returns immediately. If the semaphore's
		 value is zero then the call blocks until the semaphore's value rises above zero or
		 the call is interrupted by a signal.
	**/
	inline public function sem_wait(sem:nvim.type.uv.LuvSemT):Dynamic {
		final sem:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = sem;
		return __sem_wait(sem);
	}

	@:native("send_buffer_size")
	@:luaDotMethod
	private extern function __send_buffer_size(handle:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function send_buffer_size(handle:nvim.type.uv.UvHandleT, ?size:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __send_buffer_size(handle, size);
	}

	@:native("set_process_title")
	@:luaDotMethod
	private extern function __set_process_title(title:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the title of the current process with the string `title`.
		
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
	inline public function set_process_title(title:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __set_process_title(title);
	}

	/**
		 Sets the group ID of the process with the integer `id`.
		 **Note**:
		 This is not a libuv function and is not supported on Windows.
	**/
	@:luaDotMethod
	extern public function setgid(id:Int):Dynamic;

	/**
		 Sets the user ID of the process with the integer `id`.
		 **Note**:
		 This is not a libuv function and is not supported on Windows.
	**/
	@:luaDotMethod
	extern public function setuid(id:Int):Dynamic;

	@:native("shutdown")
	@:luaDotMethod
	private extern function __shutdown(stream:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvShutdownT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Shutdown the outgoing (write) side of a duplex stream. It waits for pending
		 write requests to complete. The callback is called after shutdown is complete.
		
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
	inline public function shutdown(stream:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvShutdownT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __shutdown(stream, callback);
	}

	@:native("signal_start")
	@:luaDotMethod
	private extern function __signal_start(signal:nvim.type.uv.UvSignalT, signame:haxe.extern.EitherType<String, Int>, callback:(signame:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Start the handle with the given callback, watching for the given signal.
		
		 See [Constants][] for supported `signame` input and output values.
		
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
	inline public function signal_start(signal:nvim.type.uv.UvSignalT, signame:haxe.extern.EitherType<String, Int>, callback:(signame:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final signal:nvim.helper.Native.LuaObject<nvim.type.uv.UvSignalT> = signal;
		return __signal_start(signal, signame, callback);
	}

	@:native("signal_start_oneshot")
	@:luaDotMethod
	private extern function __signal_start_oneshot(signal:nvim.type.uv.UvSignalT, signame:haxe.extern.EitherType<String, Int>, callback:(signame:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Same functionality as `uv.signal_start()` but the signal handler is reset the moment the signal is received.
		
		 See [Constants][] for supported `signame` input and output values.
		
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
	inline public function signal_start_oneshot(signal:nvim.type.uv.UvSignalT, signame:haxe.extern.EitherType<String, Int>, callback:(signame:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final signal:nvim.helper.Native.LuaObject<nvim.type.uv.UvSignalT> = signal;
		return __signal_start_oneshot(signal, signame, callback);
	}

	@:native("signal_stop")
	@:luaDotMethod
	private extern function __signal_stop(signal:nvim.type.uv.UvSignalT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop the handle, the callback will no longer be called.
		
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
	inline public function signal_stop(signal:nvim.type.uv.UvSignalT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final signal:nvim.helper.Native.LuaObject<nvim.type.uv.UvSignalT> = signal;
		return __signal_stop(signal);
	}

	/**
		 Pauses the thread in which this is called for a number of milliseconds.
	**/
	@:luaDotMethod
	extern public function sleep(msec:Int):Dynamic;

	@:native("socketpair")
	@:luaDotMethod
	private extern function __socketpair(?socktype:haxe.extern.EitherType<String, Int>, ?protocol:haxe.extern.EitherType<String, Int>, ?flags1:{ var nonblock : Bool; }, ?flags2:{ var nonblock : Bool; }):nvim.helper.Multireturn<Null<lua.Table.AnyTable>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Create a pair of connected sockets with the specified properties. The resulting handles can be passed to `uv.tcp_open`, used with `uv.spawn`, or for any other purpose.
		
		 See [Constants][] for supported `socktype` input values.
		
		 When `protocol` is set to 0 or nil, it will be automatically chosen based on the socket's domain and type. When `protocol` is specified as a string, it will be looked up using the `getprotobyname(3)` function (examples: `"ip"`, `"icmp"`, `"tcp"`, `"udp"`, etc).
		
		 Flags:
		  - `nonblock`: Opens the specified socket handle for `OVERLAPPED` or `FIONBIO`/`O_NONBLOCK` I/O usage. This is recommended for handles that will be used by libuv, and not usually recommended otherwise.
		
		 Equivalent to `socketpair(2)` with a domain of `AF_UNIX`.
		 Example
		 ```lua
		 -- Simple read/write with tcp
		 local fds = uv.socketpair(nil, nil, {nonblock=true}, {nonblock=true})
		
		 local sock1 = uv.new_tcp()
		 sock1:open(fds[1])
		
		 local sock2 = uv.new_tcp()
		 sock2:open(fds[2])
		
		 sock1:write("hello")
		 sock2:read_start(function(err, chunk)
		   assert(not err, err)
		   print(chunk)
		 end)
		 ```
		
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
	inline public function socketpair(?socktype:haxe.extern.EitherType<String, Int>, ?protocol:haxe.extern.EitherType<String, Int>, ?flags1:{ var nonblock : Bool; }, ?flags2:{ var nonblock : Bool; }):nvim.helper.Multireturn.Return3<Null<lua.Table.AnyTable>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final flags1:nvim.helper.Native.LuaObject<{ var nonblock : Bool; }> = flags1;
		final flags2:nvim.helper.Native.LuaObject<{ var nonblock : Bool; }> = flags2;
		return __socketpair(socktype, protocol, flags1, flags2);
	}

	@:native("spawn")
	@:luaDotMethod
	private extern function __spawn(path:String, options:nvim.type.uv.spawn.Options, on_exit:(code:Int, signal:Int) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvProcessT>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Initializes the process handle and starts the process. If the process is
		 successfully spawned, this function will return the handle and pid of the child
		 process.
		
		 Possible reasons for failing to spawn would include (but not be limited to) the
		 file to execute not existing, not having permissions to use the setuid or setgid
		 specified, or not having enough memory to allocate for the new process.
		
		 ```lua
		 local stdin = uv.new_pipe()
		 local stdout = uv.new_pipe()
		 local stderr = uv.new_pipe()
		
		 print("stdin", stdin)
		 print("stdout", stdout)
		 print("stderr", stderr)
		
		 local handle, pid = uv.spawn("cat", {
		   stdio = {stdin, stdout, stderr}
		 }, function(code, signal) -- on exit
		   print("exit code", code)
		   print("exit signal", signal)
		 end)
		
		 print("process opened", handle, pid)
		
		 uv.read_start(stdout, function(err, data)
		   assert(not err, err)
		   if data then
		     print("stdout chunk", stdout, data)
		   else
		     print("stdout end", stdout)
		   end
		 end)
		
		 uv.read_start(stderr, function(err, data)
		   assert(not err, err)
		   if data then
		     print("stderr chunk", stderr, data)
		   else
		     print("stderr end", stderr)
		   end
		 end)
		
		 uv.write(stdin, "Hello World")
		
		 uv.shutdown(stdin, function()
		   print("stdin shutdown", stdin)
		   uv.close(handle, function()
		     print("process closed", handle, pid)
		   end)
		 end)
		 ```
		
		 When the child process exits, `on_exit` is called with an exit code and signal.
		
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
	inline public function spawn(path:String, options:nvim.type.uv.spawn.Options, on_exit:(code:Int, signal:Int) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvProcessT>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>> {
		final options:nvim.helper.Native.LuaObject<nvim.type.uv.spawn.Options> = options;
		return __spawn(path, options, on_exit);
	}

	/**
		 Stop the event loop, causing `uv.run()` to end as soon as possible. This
		 will happen not sooner than the next loop iteration. If this function was called
		 before blocking for I/O, the loop won't block for I/O on this iteration.
	**/
	@:luaDotMethod
	extern public function stop():Dynamic;

	@:native("stream_get_write_queue_size")
	@:luaDotMethod
	private extern function __stream_get_write_queue_size(stream:nvim.type.uv.UvStreamT):Int;

	/**
		 Returns the stream's write queue size.
	**/
	inline public function stream_get_write_queue_size(stream:nvim.type.uv.UvStreamT):Int {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __stream_get_write_queue_size(stream);
	}

	@:native("stream_set_blocking")
	@:luaDotMethod
	private extern function __stream_set_blocking(stream:nvim.type.uv.UvStreamT, blocking:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Enable or disable blocking mode for a stream.
		
		 When blocking mode is enabled all writes complete synchronously. The interface
		 remains unchanged otherwise, e.g. completion or failure of the operation will
		 still be reported through a callback which is made asynchronously.
		 **Warning**:
		 Relying too much on this API is not recommended. It is likely to
		 change significantly in the future. Currently this only works on Windows and
		 only for `uv_pipe_t` handles. Also libuv currently makes no ordering guarantee
		 when the blocking mode is changed after write requests have already been
		 submitted. Therefore it is recommended to set the blocking mode immediately
		 after opening or creating the stream.
		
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
	inline public function stream_set_blocking(stream:nvim.type.uv.UvStreamT, blocking:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		return __stream_set_blocking(stream, blocking);
	}

	@:native("tcp_bind")
	@:luaDotMethod
	private extern function __tcp_bind(tcp:nvim.type.uv.UvTcpT, host:String, port:Int, ?flags:{ var ipv6only : Bool; }):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Bind the handle to an host and port. `host` should be an IP address and
		 not a domain name. Any `flags` are set with a table with field `ipv6only`
		 equal to `true` or `false`.
		
		 When the port is already taken, you can expect to see an `EADDRINUSE` error
		 from either `uv.tcp_bind()`, `uv.listen()` or `uv.tcp_connect()`. That is, a
		 successful call to this function does not guarantee that the call to `uv.listen()`
		 or `uv.tcp_connect()` will succeed as well.
		
		 Use a port of `0` to let the OS assign an ephemeral port.  You can look it up
		 later using `uv.tcp_getsockname()`.
		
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
	inline public function tcp_bind(tcp:nvim.type.uv.UvTcpT, host:String, port:Int, ?flags:{ var ipv6only : Bool; }):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		final flags:nvim.helper.Native.LuaObject<{ var ipv6only : Bool; }> = flags;
		return __tcp_bind(tcp, host, port, flags);
	}

	@:native("tcp_close_reset")
	@:luaDotMethod
	private extern function __tcp_close_reset(tcp:nvim.type.uv.UvTcpT, ?callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Resets a TCP connection by sending a RST packet. This is accomplished by setting
		 the SO_LINGER socket option with a linger interval of zero and then calling
		 `uv.close()`. Due to some platform inconsistencies, mixing of `uv.shutdown()`
		 and `uv.tcp_close_reset()` calls is not allowed.
		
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
	inline public function tcp_close_reset(tcp:nvim.type.uv.UvTcpT, ?callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_close_reset(tcp, callback);
	}

	@:native("tcp_connect")
	@:luaDotMethod
	private extern function __tcp_connect(tcp:nvim.type.uv.UvTcpT, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Establish an IPv4 or IPv6 TCP connection.
		 Example
		 ```lua
		 local client = uv.new_tcp()
		 client:connect("127.0.0.1", 8080, function (err)
		   -- check error and carry on.
		 end)
		 ```
		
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
	inline public function tcp_connect(tcp:nvim.type.uv.UvTcpT, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_connect(tcp, host, port, callback);
	}

	@:native("tcp_getpeername")
	@:luaDotMethod
	private extern function __tcp_getpeername(tcp:nvim.type.uv.UvTcpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the address of the peer connected to the handle.
		
		 See [Constants][] for supported address `family` output values.
		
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
	inline public function tcp_getpeername(tcp:nvim.type.uv.UvTcpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_getpeername(tcp);
	}

	@:native("tcp_getsockname")
	@:luaDotMethod
	private extern function __tcp_getsockname(tcp:nvim.type.uv.UvTcpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the current address to which the handle is bound.
		
		 See [Constants][] for supported address `family` output values.
		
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
	inline public function tcp_getsockname(tcp:nvim.type.uv.UvTcpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_getsockname(tcp);
	}

	@:native("tcp_keepalive")
	@:luaDotMethod
	private extern function __tcp_keepalive(tcp:nvim.type.uv.UvTcpT, enable:Bool, ?delay:Int, ?intvl:Int, ?cnt:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Enable / disable TCP keep-alive. `delay` is the initial delay in seconds, `intvl` is the time in seconds between individual keep-alive probes, and `cnt` is the number of probes to send before assuming the connection is dead.
		 ignored when enable is `false`.
		 **Note**:
		 `intvl` and `cnt` are only supported with Libuv >= 1.52.0.
		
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
	inline public function tcp_keepalive(tcp:nvim.type.uv.UvTcpT, enable:Bool, ?delay:Int, ?intvl:Int, ?cnt:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_keepalive(tcp, enable, delay, intvl, cnt);
	}

	@:native("tcp_nodelay")
	@:luaDotMethod
	private extern function __tcp_nodelay(tcp:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Enable / disable Nagle's algorithm.
		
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
	inline public function tcp_nodelay(tcp:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_nodelay(tcp, enable);
	}

	@:native("tcp_open")
	@:luaDotMethod
	private extern function __tcp_open(tcp:nvim.type.uv.UvTcpT, sock:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Open an existing file descriptor or SOCKET as a TCP handle.
		 **Note**:
		 The passed file descriptor or SOCKET is not checked for its type, but it's required that it represents a valid stream socket.
		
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
	inline public function tcp_open(tcp:nvim.type.uv.UvTcpT, sock:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_open(tcp, sock);
	}

	@:native("tcp_simultaneous_accepts")
	@:luaDotMethod
	private extern function __tcp_simultaneous_accepts(tcp:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Enable / disable simultaneous asynchronous accept requests that are queued by
		 the operating system when listening for new TCP connections.
		
		 This setting is used to tune a TCP server for the desired performance. Having
		 simultaneous accepts can significantly improve the rate of accepting connections
		 (which is why it is enabled by default) but may lead to uneven load distribution
		 in multi-process setups.
		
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
	inline public function tcp_simultaneous_accepts(tcp:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_simultaneous_accepts(tcp, enable);
	}

	@:native("tcp_write_queue_size")
	@:luaDotMethod
	private extern function __tcp_write_queue_size(tcp:nvim.type.uv.UvTcpT):Dynamic;

	@:deprecated
	inline public function tcp_write_queue_size(tcp:nvim.type.uv.UvTcpT):Dynamic {
		final tcp:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = tcp;
		return __tcp_write_queue_size(tcp);
	}

	@:native("thread_detach")
	@:luaDotMethod
	private extern function __thread_detach(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Detaches a thread. Detached threads automatically release their resources upon
		 termination, eliminating the need for the application to call `uv.thread_join`.
		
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
	inline public function thread_detach(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_detach(thread);
	}

	@:native("thread_equal")
	@:luaDotMethod
	private extern function __thread_equal(thread:nvim.type.uv.LuvThreadT, other_thread:nvim.type.uv.LuvThreadT):Bool;

	/**
		 Returns a boolean indicating whether two threads are the same. This function is
		 equivalent to the `__eq` metamethod.
	**/
	inline public function thread_equal(thread:nvim.type.uv.LuvThreadT, other_thread:nvim.type.uv.LuvThreadT):Bool {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		final other_thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = other_thread;
		return __thread_equal(thread, other_thread);
	}

	@:native("thread_getaffinity")
	@:luaDotMethod
	private extern function __thread_getaffinity(thread:nvim.type.uv.LuvThreadT, ?mask_size:Int):nvim.helper.Multireturn<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the specified thread's affinity setting.
		
		 If `mask_size` is provided, it must be greater than or equal to
		 `uv.cpumask_size()`. If the `mask_size` parameter is omitted, then the return
		 of `uv.cpumask_size()` will be used. Returns an array-like table where each of
		 the keys correspond to a CPU number and the values are booleans that represent
		 whether the `thread` is eligible to run on that CPU.
		
		 **Note:** Thread affinity getting is not atomic on Windows. Unsupported on macOS.
		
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
	inline public function thread_getaffinity(thread:nvim.type.uv.LuvThreadT, ?mask_size:Int):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_getaffinity(thread, mask_size);
	}

	@:native("thread_getcpu")
	@:luaDotMethod
	private extern function __thread_getcpu():nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the CPU number on which the calling thread is running.
		
		 **Note:** The first CPU will be returned as the number 1, not 0. This allows for
		 the number to correspond with the table keys used in `uv.thread_getaffinity` and
		 `uv.thread_setaffinity`.
		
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
	inline public function thread_getcpu():nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __thread_getcpu();
	}

	@:native("thread_getname")
	@:luaDotMethod
	private extern function __thread_getname(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the name of the thread specified by `thread`.
		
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
	inline public function thread_getname(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_getname(thread);
	}

	@:native("thread_getpriority")
	@:luaDotMethod
	private extern function __thread_getpriority(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the  thread's priority setting.
		
		 Retrieves the scheduling priority of the specified thread. The returned priority
		 value is platform dependent.
		
		 For Linux, when schedule policy is SCHED_OTHER (default), priority is 0.
		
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
	inline public function thread_getpriority(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_getpriority(thread);
	}

	@:native("thread_join")
	@:luaDotMethod
	private extern function __thread_join(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Waits for the `thread` to finish executing its entry function.
		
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
	inline public function thread_join(thread:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_join(thread);
	}

	/**
		 Returns the handle for the thread in which this is called.
	**/
	@:luaDotMethod
	extern public function thread_self():nvim.type.uv.LuvThreadT;

	@:native("thread_setaffinity")
	@:luaDotMethod
	private extern function __thread_setaffinity(thread:nvim.type.uv.LuvThreadT, affinity:lua.Table<Int, Bool>, ?get_old_affinity:Bool):nvim.helper.Multireturn<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the specified thread's affinity setting.
		
		 `affinity` must be a table where each of the keys are a CPU number and the
		 values are booleans that represent whether the `thread` should be eligible to
		 run on that CPU. If the length of the `affinity` table is not greater than or
		 equal to `uv.cpumask_size()`, any CPU numbers missing from the table will have
		 their affinity set to `false`. If setting the affinity of more than
		 `uv.cpumask_size()` CPUs is desired, `affinity` must be an array-like table
		 with no gaps, since `#affinity` will be used as the `cpumask_size` if it is
		 greater than `uv.cpumask_size()`.
		
		 If `get_old_affinity` is `true`, the previous affinity settings for the `thread`
		 will be returned. Otherwise, `true` is returned after a successful call.
		
		 **Note:** Thread affinity setting is not atomic on Windows. Unsupported on macOS.
		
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
	inline public function thread_setaffinity(thread:nvim.type.uv.LuvThreadT, affinity:lua.Table<Int, Bool>, ?get_old_affinity:Bool):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_setaffinity(thread, affinity, get_old_affinity);
	}

	@:native("thread_setname")
	@:luaDotMethod
	private extern function __thread_setname(name:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the name of the current thread. Different platforms define different limits
		 on the max number of characters a thread name can be: Linux, IBM i (16), macOS
		 (64), Windows (32767), and NetBSD (32), etc. The name will be truncated
		 if `name` is larger than the limit of the platform.
		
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
	inline public function thread_setname(name:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __thread_setname(name);
	}

	@:native("thread_setpriority")
	@:luaDotMethod
	private extern function __thread_setpriority(thread:nvim.type.uv.LuvThreadT, priority:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Sets the specified thread's scheduling priority setting. It requires elevated
		 privilege to set specific priorities on some platforms.
		
		 The priority can be set to the following constants.
		
		 - uv.constants.THREAD_PRIORITY_HIGHEST
		 - uv.constants.THREAD_PRIORITY_ABOVE_NORMAL
		 - uv.constants.THREAD_PRIORITY_NORMAL
		 - uv.constants.THREAD_PRIORITY_BELOW_NORMAL
		 - uv.constants.THREAD_PRIORITY_LOWEST
		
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
	inline public function thread_setpriority(thread:nvim.type.uv.LuvThreadT, priority:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = thread;
		return __thread_setpriority(thread, priority);
	}

	@:native("timer_again")
	@:luaDotMethod
	private extern function __timer_again(timer:nvim.type.uv.UvTimerT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function timer_again(timer:nvim.type.uv.UvTimerT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_again(timer);
	}

	@:native("timer_get_due_in")
	@:luaDotMethod
	private extern function __timer_get_due_in(timer:nvim.type.uv.UvTimerT):Int;

	/**
		 Get the timer due value or 0 if it has expired. The time is relative to `uv.now()`.
	**/
	inline public function timer_get_due_in(timer:nvim.type.uv.UvTimerT):Int {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_get_due_in(timer);
	}

	@:native("timer_get_repeat")
	@:luaDotMethod
	private extern function __timer_get_repeat(timer:nvim.type.uv.UvTimerT):Int;

	/**
		 Get the timer repeat value.
	**/
	inline public function timer_get_repeat(timer:nvim.type.uv.UvTimerT):Int {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_get_repeat(timer);
	}

	@:native("timer_set_repeat")
	@:luaDotMethod
	private extern function __timer_set_repeat(timer:nvim.type.uv.UvTimerT, repeat_:Int):Dynamic;

	/**
		 Set the repeat interval value in milliseconds. The timer will be scheduled to
		 run on the given interval, regardless of the callback execution duration, and
		 will follow normal timer semantics in the case of a time-slice overrun.
		
		 For example, if a 50 ms repeating timer first runs for 17 ms, it will be
		 scheduled to run again 33 ms later. If other tasks consume more than the 33 ms
		 following the first timer callback, then the callback will run as soon as
		 possible.
	**/
	inline public function timer_set_repeat(timer:nvim.type.uv.UvTimerT, repeat_:Int):Dynamic {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_set_repeat(timer, repeat_);
	}

	@:native("timer_start")
	@:luaDotMethod
	private extern function __timer_start(timer:nvim.type.uv.UvTimerT, timeout:Int, repeat_:Int, callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function timer_start(timer:nvim.type.uv.UvTimerT, timeout:Int, repeat_:Int, callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_start(timer, timeout, repeat_, callback);
	}

	@:native("timer_stop")
	@:luaDotMethod
	private extern function __timer_stop(timer:nvim.type.uv.UvTimerT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function timer_stop(timer:nvim.type.uv.UvTimerT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final timer:nvim.helper.Native.LuaObject<nvim.type.uv.UvTimerT> = timer;
		return __timer_stop(timer);
	}

	@:native("translate_sys_error")
	@:luaDotMethod
	private extern function __translate_sys_error(errcode:Int):nvim.helper.Multireturn<Null<String>, Null<String>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the libuv error message and error name (both in string form, see [`err` and `name` in Error Handling](file:///usr/local/share/nvim/runtime/lua/uv/%23error-handling)) equivalent to the given platform dependent error code: POSIX error codes on Unix (the ones stored in errno), and Win32 error codes on Windows (those returned by GetLastError() or WSAGetLastError()).
	**/
	inline public function translate_sys_error(errcode:Int):nvim.helper.Multireturn.Return2<Null<String>, Null<String>> {
		return __translate_sys_error(errcode);
	}

	@:native("try_write")
	@:luaDotMethod
	private extern function __try_write(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Same as `uv.write()`, but won't queue a write request if it can't be completed
		 immediately.
		
		 Will return number of bytes written (can be less than the supplied buffer size).
		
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
	inline public function try_write(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __try_write(stream, data);
	}

	@:native("try_write2")
	@:luaDotMethod
	private extern function __try_write2(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Like `uv.write2()`, but with the properties of `uv.try_write()`. Not supported on Windows, where it returns `UV_EAGAIN`.
		
		 Will return number of bytes written (can be less than the supplied buffer size).
		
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
	inline public function try_write2(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		final send_handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = send_handle;
		return __try_write2(stream, data, send_handle);
	}

	@:native("tty_get_vterm_state")
	@:luaDotMethod
	private extern function __tty_get_vterm_state():nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the current state of whether console virtual terminal sequences are handled
		 by libuv or the console. The return value is `"supported"` or `"unsupported"`.
		
		 This function is not implemented on Unix, where it returns `ENOTSUP`.
		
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
	inline public function tty_get_vterm_state():nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __tty_get_vterm_state();
	}

	@:native("tty_get_winsize")
	@:luaDotMethod
	private extern function __tty_get_winsize(tty:nvim.type.uv.UvTtyT):nvim.helper.Multireturn<Null<Int>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Gets the current Window width and height.
		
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
	inline public function tty_get_winsize(tty:nvim.type.uv.UvTtyT):nvim.helper.Multireturn.Return3<Null<Int>, haxe.extern.EitherType<String, Int>, Null<nvim.type.uv.ErrorName>> {
		final tty:nvim.helper.Native.LuaObject<nvim.type.uv.UvTtyT> = tty;
		return __tty_get_winsize(tty);
	}

	@:native("tty_reset_mode")
	@:luaDotMethod
	private extern function __tty_reset_mode():nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 To be called when the program exits. Resets TTY settings to default values for
		 the next process to take over.
		
		 This function is async signal-safe on Unix platforms but can fail with error
		 code `EBUSY` if you call it when execution is inside `uv.tty_set_mode()`.
		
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
	inline public function tty_reset_mode():nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __tty_reset_mode();
	}

	@:native("tty_set_mode")
	@:luaDotMethod
	private extern function __tty_set_mode(tty:nvim.type.uv.UvTtyT, mode:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set the TTY using the specified terminal mode.
		
		 See [Constants][] for supported TTY mode input values.
		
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
	inline public function tty_set_mode(tty:nvim.type.uv.UvTtyT, mode:haxe.extern.EitherType<String, Int>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final tty:nvim.helper.Native.LuaObject<nvim.type.uv.UvTtyT> = tty;
		return __tty_set_mode(tty, mode);
	}

	/**
		 Controls whether console virtual terminal sequences are processed by libuv or
		 console. Useful in particular for enabling ConEmu support of ANSI X3.64 and
		 Xterm 256 colors. Otherwise Windows10 consoles are usually detected
		 automatically. State should be one of: `"supported"` or `"unsupported"`.
		
		 This function is only meaningful on Windows systems. On Unix it is silently
		 ignored.
	**/
	@:luaDotMethod
	extern public function tty_set_vterm_state(state:String):Dynamic;

	@:native("udp_bind")
	@:luaDotMethod
	private extern function __udp_bind(udp:nvim.type.uv.UvUdpT, host:String, port:Float, ?flags:nvim.type.uv.udp_bind.Flags):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Bind the UDP handle to an IP address and port. Any `flags` are set with a table
		 with fields `reuseaddr`, `ipv6only`, `linux_recverr`, `reuseport` equal to `true` or `false`.
		
		 - `reuseaddr`: Indicates if SO_REUSEADDR will be set when binding the handle.
		   This sets the SO_REUSEPORT socket flag on the BSDs (except for
		   DragonFlyBSD), OS X, and other platforms where SO_REUSEPORTs don't
		   have the capability of load balancing, as the opposite of what
		   `reuseport` would do. On other Unix platforms, it sets the
		   SO_REUSEADDR flag. What that means is that multiple threads or
		   processes can bind to the same address without error (provided
		   they all set the flag) but only the last one to bind will receive
		   any traffic, in effect "stealing" the port from the previous listener.
		 - `ipv6only`: Disables dual stack mode.
		 - `linux_recverr`: Indicates if IP_RECVERR/IPV6_RECVERR will be set when binding the handle.
		   This sets IP_RECVERR for IPv4 and IPV6_RECVERR for IPv6 UDP sockets on
		   Linux. This stops the Linux kernel from suppressing some ICMP error messages
		   and enables full ICMP error reporting for faster failover.
		   This flag is no-op on platforms other than Linux.
		 - `reuseport`: Indicates if SO_REUSEPORT will be set when binding the handle.
		   This sets the SO_REUSEPORT socket option on supported platforms.
		   Unlike `reuseaddr`, this flag will make multiple threads or
		   processes that are binding to the same address and port "share"
		   the port, which means incoming datagrams are distributed across
		   the receiving sockets among threads or processes.
		   This flag is available only on Linux 3.9+, DragonFlyBSD 3.6+,
		   FreeBSD 12.0+, Solaris 11.4, and AIX 7.2.5+ for now.
		 **Note**:
		 The flag `linux_recverr` is only supported with Libuv >= 1.42.0.
		 The flag `reuseport` is only supported with Libuv >= 1.49.0.
		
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
	inline public function udp_bind(udp:nvim.type.uv.UvUdpT, host:String, port:Float, ?flags:nvim.type.uv.udp_bind.Flags):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		final flags:nvim.helper.Native.LuaObject<nvim.type.uv.udp_bind.Flags> = flags;
		return __udp_bind(udp, host, port, flags);
	}

	@:native("udp_connect")
	@:luaDotMethod
	private extern function __udp_connect(udp:nvim.type.uv.UvUdpT, host:String, port:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Associate the UDP handle to a remote address and port, so every message sent by
		 this handle is automatically sent to that destination. Calling this function
		 with a NULL addr disconnects the handle. Trying to call `uv.udp_connect()` on an
		 already connected handle will result in an `EISCONN` error. Trying to disconnect
		 a handle that is not connected will return an `ENOTCONN` error.
		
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
	inline public function udp_connect(udp:nvim.type.uv.UvUdpT, host:String, port:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_connect(udp, host, port);
	}

	@:native("udp_get_send_queue_count")
	@:luaDotMethod
	private extern function __udp_get_send_queue_count(udp:nvim.type.uv.UvUdpT):Int;

	/**
		 Returns the handle's send queue count.
	**/
	inline public function udp_get_send_queue_count(udp:nvim.type.uv.UvUdpT):Int {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_get_send_queue_count(udp);
	}

	@:native("udp_get_send_queue_size")
	@:luaDotMethod
	private extern function __udp_get_send_queue_size(udp:nvim.type.uv.UvUdpT):Int;

	/**
		 Returns the handle's send queue size.
	**/
	inline public function udp_get_send_queue_size(udp:nvim.type.uv.UvUdpT):Int {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_get_send_queue_size(udp);
	}

	@:native("udp_getpeername")
	@:luaDotMethod
	private extern function __udp_getpeername(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the remote IP and port of the UDP handle on connected UDP handles.
		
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
	inline public function udp_getpeername(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_getpeername(udp);
	}

	@:native("udp_getsockname")
	@:luaDotMethod
	private extern function __udp_getsockname(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Get the local IP and port of the UDP handle.
		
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
	inline public function udp_getsockname(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_getsockname(udp);
	}

	@:native("udp_open")
	@:luaDotMethod
	private extern function __udp_open(udp:nvim.type.uv.UvUdpT, fd:Int, ?flags:haxe.extern.EitherType<Int, { @:optional
	var reuseaddr : Null<Bool>; @:optional
	var reuseport : Null<Bool>; }>):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Opens an existing file descriptor or Windows SOCKET as a UDP handle.
		
		 Unix only: The only requirement of the sock argument is that it follows the
		 datagram contract (works in unconnected mode, supports sendmsg()/recvmsg(),
		 etc). In other words, other datagram-type sockets like raw sockets or netlink
		 sockets can also be passed to this function.
		
		 The file descriptor is set to non-blocking mode.
		
		 Note: The passed file descriptor or SOCKET is not checked for its type, but
		 it's required that it represents a valid datagram socket.
		 **Note**:
		 `flags` is only supported with Libuv >= 1.52.0.
		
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
	inline public function udp_open(udp:nvim.type.uv.UvUdpT, fd:Int, ?flags:haxe.extern.EitherType<Int, { @:optional
	var reuseaddr : Null<Bool>; @:optional
	var reuseport : Null<Bool>; }>):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_open(udp, fd, flags);
	}

	@:native("udp_recv_start")
	@:luaDotMethod
	private extern function __udp_recv_start(udp:nvim.type.uv.UvUdpT, callback:nvim.type.uv.udp_recv_start.Callback):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Prepare for receiving data. If the socket has not previously been bound with
		 `uv.udp_bind()` it is bound to `0.0.0.0` (the "all interfaces" IPv4 address)
		 and a random port number.
		
		 See [Constants][] for supported address `family` output values.
		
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
	inline public function udp_recv_start(udp:nvim.type.uv.UvUdpT, callback:nvim.type.uv.udp_recv_start.Callback):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		final callback:nvim.helper.Native.LuaObject<nvim.type.uv.udp_recv_start.Callback> = callback;
		return __udp_recv_start(udp, callback);
	}

	@:native("udp_recv_stop")
	@:luaDotMethod
	private extern function __udp_recv_stop(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Stop listening for incoming datagrams.
		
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
	inline public function udp_recv_stop(udp:nvim.type.uv.UvUdpT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_recv_stop(udp);
	}

	@:native("udp_send")
	@:luaDotMethod
	private extern function __udp_send(udp:nvim.type.uv.UvUdpT, data:nvim.type.uv.Buffer, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvUdpSendT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Send data over the UDP socket. If the socket has not previously been bound
		 with `uv.udp_bind()` it will be bound to `0.0.0.0` (the "all interfaces" IPv4
		 address) and a random port number.
		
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
	inline public function udp_send(udp:nvim.type.uv.UvUdpT, data:nvim.type.uv.Buffer, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvUdpSendT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __udp_send(udp, data, host, port, callback);
	}

	@:native("udp_set_broadcast")
	@:luaDotMethod
	private extern function __udp_set_broadcast(udp:nvim.type.uv.UvUdpT, on:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set broadcast on or off.
		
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
	inline public function udp_set_broadcast(udp:nvim.type.uv.UvUdpT, on:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_broadcast(udp, on);
	}

	@:native("udp_set_membership")
	@:luaDotMethod
	private extern function __udp_set_membership(udp:nvim.type.uv.UvUdpT, multicast_addr:String, ?interface_addr:String, membership:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set membership for a multicast address. `multicast_addr` is multicast address to
		 set membership for. `interface_addr` is interface address. `membership` can be
		 the string `"leave"` or `"join"`.
		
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
	inline public function udp_set_membership(udp:nvim.type.uv.UvUdpT, multicast_addr:String, ?interface_addr:String, membership:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_membership(udp, multicast_addr, interface_addr, membership);
	}

	@:native("udp_set_multicast_interface")
	@:luaDotMethod
	private extern function __udp_set_multicast_interface(udp:nvim.type.uv.UvUdpT, interface_addr:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set the multicast interface to send or receive data on.
		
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
	inline public function udp_set_multicast_interface(udp:nvim.type.uv.UvUdpT, interface_addr:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_multicast_interface(udp, interface_addr);
	}

	@:native("udp_set_multicast_loop")
	@:luaDotMethod
	private extern function __udp_set_multicast_loop(udp:nvim.type.uv.UvUdpT, on:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set IP multicast loop flag. Makes multicast packets loop back to local
		 sockets.
		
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
	inline public function udp_set_multicast_loop(udp:nvim.type.uv.UvUdpT, on:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_multicast_loop(udp, on);
	}

	@:native("udp_set_multicast_ttl")
	@:luaDotMethod
	private extern function __udp_set_multicast_ttl(udp:nvim.type.uv.UvUdpT, ttl:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set the multicast ttl.
		
		 `ttl` is an integer 1 through 255.
		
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
	inline public function udp_set_multicast_ttl(udp:nvim.type.uv.UvUdpT, ttl:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_multicast_ttl(udp, ttl);
	}

	@:native("udp_set_source_membership")
	@:luaDotMethod
	private extern function __udp_set_source_membership(udp:nvim.type.uv.UvUdpT, multicast_addr:String, ?interface_addr:String, source_addr:String, membership:String):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set membership for a source-specific multicast group. `multicast_addr` is multicast
		 address to set membership for. `interface_addr` is interface address. `source_addr`
		 is source address. `membership` can be the string `"leave"` or `"join"`.
		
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
	inline public function udp_set_source_membership(udp:nvim.type.uv.UvUdpT, multicast_addr:String, ?interface_addr:String, source_addr:String, membership:String):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_source_membership(udp, multicast_addr, interface_addr, source_addr, membership);
	}

	@:native("udp_set_ttl")
	@:luaDotMethod
	private extern function __udp_set_ttl(udp:nvim.type.uv.UvUdpT, ttl:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Set the time to live.
		
		 `ttl` is an integer 1 through 255.
		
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
	inline public function udp_set_ttl(udp:nvim.type.uv.UvUdpT, ttl:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_set_ttl(udp, ttl);
	}

	@:native("udp_try_send")
	@:luaDotMethod
	private extern function __udp_try_send(udp:nvim.type.uv.UvUdpT, data:nvim.type.uv.Buffer, host:String, port:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Same as `uv.udp_send()`, but won't queue a send request if it can't be
		 completed immediately.
		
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
	inline public function udp_try_send(udp:nvim.type.uv.UvUdpT, data:nvim.type.uv.Buffer, host:String, port:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __udp_try_send(udp, data, host, port);
	}

	@:native("udp_try_send2")
	@:luaDotMethod
	private extern function __udp_try_send2(udp:nvim.type.uv.UvUdpT, messages:lua.Table<Int, { var data : nvim.type.uv.Buffer; var addr : { var ip : String; var port : Int; }; }>, ?flags:haxe.extern.EitherType<lua.Table.AnyTable, Int>, port:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Like `uv.udp_try_send()`, but can send multiple datagrams.
		 Lightweight abstraction around `sendmmsg(2)`, with a `sendmsg(2)` fallback loop
		 for platforms that do not support the former. The `udp` handle must be fully
		 initialized, either from a `uv.udp_bind` call, another call that will bind
		 automatically (`udp_send`, `udp_try_send`, etc), or from `uv.udp_connect`.
		
		 `messages` should be an array-like table, where `addr` must be specified
		 if the `udp` has not been connected via `udp_connect`. Otherwise, `addr`
		 must be `nil`.
		
		 `flags` is reserved for future extension and must currently be `nil` or `0` or
		 `{}`.
		
		 Returns the number of messages sent successfully. An error will only be returned
		 if the first datagram failed to be sent.
		 Example
		 ```lua
		 -- If client:connect(...) was not called
		 local addr = { ip = "127.0.0.1", port = 1234 }
		 client:try_send2({
		   { data = "Message 1", addr = addr },
		   { data = "Message 2", addr = addr },
		 })
		
		 -- If client:connect(...) was called
		 client:try_send2({
		   { data = "Message 1" },
		   { data = "Message 2" },
		 })
		 ```
		
		```lua
		flags:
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
	inline public function udp_try_send2(udp:nvim.type.uv.UvUdpT, messages:lua.Table<Int, { var data : nvim.type.uv.Buffer; var addr : { var ip : String; var port : Int; }; }>, ?flags:haxe.extern.EitherType<lua.Table.AnyTable, Int>, port:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final udp:nvim.helper.Native.LuaObject<nvim.type.uv.UvUdpT> = udp;
		return __udp_try_send2(udp, messages, flags, port);
	}

	@:native("unref")
	@:luaDotMethod
	private extern function __unref(handle:nvim.type.uv.UvHandleT):Dynamic;

	/**
		 Un-reference the given handle. References are idempotent, that is, if a handle
		 is not referenced calling this function again will have no effect.
	**/
	inline public function unref(handle:nvim.type.uv.UvHandleT):Dynamic {
		final handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvHandleT> = handle;
		return __unref(handle);
	}

	/**
		 Update the event loop's concept of "now". Libuv caches the current time at the
		 start of the event loop tick in order to reduce the number of time-related
		 system calls.
		
		 You won't normally need to call this function unless you have callbacks that
		 block the event loop for longer periods of time, where "longer" is somewhat
		 subjective but probably on the order of a millisecond or more.
	**/
	@:luaDotMethod
	extern public function update_time():Dynamic;

	@:native("uptime")
	@:luaDotMethod
	private extern function __uptime():nvim.helper.Multireturn<Null<Float>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Returns the current system uptime in seconds.
		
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
	inline public function uptime():nvim.helper.Multireturn.Return3<Null<Float>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		return __uptime();
	}

	/**
		 Get the length (in bytes) of a UTF-16 (or UCS-2) string `utf16` value after converting it to WTF-8.
	**/
	@:luaDotMethod
	extern public function utf16_length_as_wtf8(utf16:String):Int;

	/**
		 Convert UTF-16 (or UCS-2) string `utf16` to WTF-8 string. The endianness of the UTF-16 (or UCS-2) string is assumed to be the same as the native endianness of the platform.
	**/
	@:luaDotMethod
	extern public function utf16_to_wtf8(utf16:String):String;

	/**
		 Returns the libuv version packed into a single integer. 8 bits are used for each
		 component, with the patch number stored in the 8 least significant bits. For
		 example, this would be 0x010203 in libuv 1.2.3.
	**/
	@:luaDotMethod
	extern public function version():Int;

	/**
		 Returns the libuv version number as a string. For example, this would be "1.2.3"
		 in libuv 1.2.3. For non-release versions, the version suffix is included.
	**/
	@:luaDotMethod
	extern public function version_string():String;

	/**
		 Walk the list of handles: `callback` will be executed with each handle.
		 Example
		 ```lua
		 -- Example usage of uv.walk to close all handles that aren't already closing.
		 uv.walk(function (handle)
		   if not handle:is_closing() then
		     handle:close()
		   end
		 end)
		 ```
	**/
	@:luaDotMethod
	extern public function walk(callback:(handle:nvim.type.uv.UvHandleT) -> Dynamic):Dynamic;

	@:native("write")
	@:luaDotMethod
	private extern function __write(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Write data to stream.
		
		 `data` can either be a Lua string or a table of strings. If a table is passed
		 in, the C backend will use writev to send all strings in a single system call.
		
		 The optional `callback` is for knowing when the write is complete.
		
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
	inline public function write(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __write(stream, data, callback);
	}

	@:native("write2")
	@:luaDotMethod
	private extern function __write2(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Extended write function for sending handles over a pipe. The pipe must be
		 initialized with `ipc` option `true`.
		 **Note**:
		 `send_handle` must be a TCP socket or pipe, which is a server or a
		 connection (listening or connected state). Bound sockets or pipes will be
		 assumed to be servers.
		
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
	inline public function write2(stream:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = stream;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		final send_handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = send_handle;
		return __write2(stream, data, send_handle, callback);
	}

	/**
		 Get the length (in UTF-16 code units) of a WTF-8 `wtf8` value after converting it to UTF-16 (or UCS-2). Note: The number of bytes needed for a UTF-16 (or UCS-2) string is `<number of code units> * 2`.
	**/
	@:luaDotMethod
	extern public function wtf8_length_as_utf16(wtf8:String):Int;

	/**
		 Convert WTF-8 string in `wtf8` to UTF-16 (or UCS-2) string. The endianness of the UTF-16 (or UCS-2) string will be the same as the native endianness of the platform.
	**/
	@:luaDotMethod
	extern public function wtf8_to_utf16(wtf8:String):String;

}