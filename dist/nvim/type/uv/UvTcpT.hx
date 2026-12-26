package nvim.type.uv;

/**
	 # `uv_tcp_t` - TCP handle
	
	 > [`uv_handle_t`][] and [`uv_stream_t`][] functions also apply.
	
	 TCP handles are used to represent both TCP streams and servers.
**/
@:structInit class UvTcpT {
	@:native("accept")
	private extern function __accept(self:nvim.type.uv.UvStreamT, client_stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function accept(self:nvim.type.uv.UvStreamT, client_stream:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		final client_stream:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = client_stream;
		return __accept(self, client_stream);
	}

	@:native("bind")
	private extern function __bind(self:nvim.type.uv.UvTcpT, host:String, port:Int, ?flags:{ var ipv6only : Bool; }):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function bind(self:nvim.type.uv.UvTcpT, host:String, port:Int, ?flags:{ var ipv6only : Bool; }):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		final flags:nvim.helper.Native.LuaObject<{ var ipv6only : Bool; }> = flags;
		return __bind(self, host, port, flags);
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

	@:native("close_reset")
	private extern function __close_reset(self:nvim.type.uv.UvTcpT, ?callback:() -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function close_reset(self:nvim.type.uv.UvTcpT, ?callback:() -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __close_reset(self, callback);
	}

	@:native("connect")
	private extern function __connect(self:nvim.type.uv.UvTcpT, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function connect(self:nvim.type.uv.UvTcpT, host:String, port:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvConnectT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __connect(self, host, port, callback);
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

	@:native("get_write_queue_size")
	private extern function __get_write_queue_size(self:nvim.type.uv.UvStreamT):Int;

	/**
		 Returns the stream's write queue size.
	**/
	inline public function get_write_queue_size(self:nvim.type.uv.UvStreamT):Int {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __get_write_queue_size(self);
	}

	@:native("getpeername")
	private extern function __getpeername(self:nvim.type.uv.UvTcpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function getpeername(self:nvim.type.uv.UvTcpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __getpeername(self);
	}

	@:native("getsockname")
	private extern function __getsockname(self:nvim.type.uv.UvTcpT):nvim.helper.Multireturn<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function getsockname(self:nvim.type.uv.UvTcpT):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.Socketinfo>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __getsockname(self);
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

	@:native("is_readable")
	private extern function __is_readable(self:nvim.type.uv.UvStreamT):Bool;

	/**
		 Returns `true` if the stream is readable, `false` otherwise.
	**/
	inline public function is_readable(self:nvim.type.uv.UvStreamT):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __is_readable(self);
	}

	@:native("is_writable")
	private extern function __is_writable(self:nvim.type.uv.UvStreamT):Bool;

	/**
		 Returns `true` if the stream is writable, `false` otherwise.
	**/
	inline public function is_writable(self:nvim.type.uv.UvStreamT):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __is_writable(self);
	}

	@:native("keepalive")
	private extern function __keepalive(self:nvim.type.uv.UvTcpT, enable:Bool, ?delay:Int, ?intvl:Int, ?cnt:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function keepalive(self:nvim.type.uv.UvTcpT, enable:Bool, ?delay:Int, ?intvl:Int, ?cnt:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __keepalive(self, enable, delay, intvl, cnt);
	}

	@:native("listen")
	private extern function __listen(self:nvim.type.uv.UvStreamT, backlog:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function listen(self:nvim.type.uv.UvStreamT, backlog:Int, callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __listen(self, backlog, callback);
	}

	@:native("nodelay")
	private extern function __nodelay(self:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function nodelay(self:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __nodelay(self, enable);
	}

	@:native("open")
	private extern function __open(self:nvim.type.uv.UvTcpT, sock:Int):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function open(self:nvim.type.uv.UvTcpT, sock:Int):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __open(self, sock);
	}

	@:native("read_start")
	private extern function __read_start(self:nvim.type.uv.UvStreamT, callback:(?err:String, ?data:String) -> Dynamic):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function read_start(self:nvim.type.uv.UvStreamT, callback:(?err:String, ?data:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __read_start(self, callback);
	}

	@:native("read_stop")
	private extern function __read_stop(self:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function read_stop(self:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __read_stop(self);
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

	@:native("set_blocking")
	private extern function __set_blocking(self:nvim.type.uv.UvStreamT, blocking:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function set_blocking(self:nvim.type.uv.UvStreamT, blocking:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __set_blocking(self, blocking);
	}

	@:native("shutdown")
	private extern function __shutdown(self:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvShutdownT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function shutdown(self:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvShutdownT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		return __shutdown(self, callback);
	}

	@:native("simultaneous_accepts")
	private extern function __simultaneous_accepts(self:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function simultaneous_accepts(self:nvim.type.uv.UvTcpT, enable:Bool):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __simultaneous_accepts(self, enable);
	}

	@:native("try_write")
	private extern function __try_write(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function try_write(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __try_write(self, data);
	}

	@:native("try_write2")
	private extern function __try_write2(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function try_write2(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		final send_handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = send_handle;
		return __try_write2(self, data, send_handle);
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

	@:native("write")
	private extern function __write(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function write(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		return __write(self, data, callback);
	}

	@:native("write2")
	private extern function __write2(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function write2(self:nvim.type.uv.UvStreamT, data:nvim.type.uv.Buffer, send_handle:nvim.type.uv.UvStreamT, ?callback:(?err:String) -> Dynamic):nvim.helper.Multireturn.Return3<Null<nvim.type.uv.UvWriteT>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = self;
		final data:nvim.helper.Native.LuaObject<nvim.type.uv.Buffer> = data;
		final send_handle:nvim.helper.Native.LuaObject<nvim.type.uv.UvStreamT> = send_handle;
		return __write2(self, data, send_handle, callback);
	}

	@:native("write_queue_size")
	private extern function __write_queue_size(self:nvim.type.uv.UvTcpT):Dynamic;

	@:deprecated
	inline public function write_queue_size(self:nvim.type.uv.UvTcpT):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.UvTcpT> = self;
		return __write_queue_size(self);
	}

}