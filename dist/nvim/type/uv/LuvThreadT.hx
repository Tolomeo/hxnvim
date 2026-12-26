package nvim.type.uv;

@:structInit class LuvThreadT {
	@:native("detach")
	private extern function __detach(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function detach(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __detach(self);
	}

	@:native("equal")
	private extern function __equal(self:nvim.type.uv.LuvThreadT, other_thread:nvim.type.uv.LuvThreadT):Bool;

	/**
		 Returns a boolean indicating whether two threads are the same. This function is
		 equivalent to the `__eq` metamethod.
	**/
	inline public function equal(self:nvim.type.uv.LuvThreadT, other_thread:nvim.type.uv.LuvThreadT):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		final other_thread:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = other_thread;
		return __equal(self, other_thread);
	}

	@:native("getaffinity")
	private extern function __getaffinity(self:nvim.type.uv.LuvThreadT, ?mask_size:Int):nvim.helper.Multireturn<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function getaffinity(self:nvim.type.uv.LuvThreadT, ?mask_size:Int):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __getaffinity(self, mask_size);
	}

	@:native("getname")
	private extern function __getname(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function getname(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<String>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __getname(self);
	}

	@:native("getpriority")
	private extern function __getpriority(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function getpriority(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Int>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __getpriority(self);
	}

	@:native("join")
	private extern function __join(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function join(self:nvim.type.uv.LuvThreadT):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __join(self);
	}

	@:native("setaffinity")
	private extern function __setaffinity(self:nvim.type.uv.LuvThreadT, affinity:lua.Table<Int, Bool>, ?get_old_affinity:Bool):nvim.helper.Multireturn<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function setaffinity(self:nvim.type.uv.LuvThreadT, affinity:lua.Table<Int, Bool>, ?get_old_affinity:Bool):nvim.helper.Multireturn.Return3<Null<lua.Table<Int, Bool>>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __setaffinity(self, affinity, get_old_affinity);
	}

	@:native("setpriority")
	private extern function __setpriority(self:nvim.type.uv.LuvThreadT, priority:Int):nvim.helper.Multireturn<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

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
	inline public function setpriority(self:nvim.type.uv.LuvThreadT, priority:Int):nvim.helper.Multireturn.Return3<Null<Bool>, Null<String>, Null<nvim.type.uv.ErrorName>> {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvThreadT> = self;
		return __setpriority(self, priority);
	}

}