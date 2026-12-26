package nvim.type.uv;

@:structInit class LuvSemT {
	@:native("post")
	private extern function __post(self:nvim.type.uv.LuvSemT):Dynamic;

	/**
		 Increments (unlocks) a semaphore, if the semaphore's value consequently becomes
		 greater than zero then another thread blocked in a sem_wait call will be woken
		 and proceed to decrement the semaphore.
	**/
	inline public function post(self:nvim.type.uv.LuvSemT):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = self;
		return __post(self);
	}

	@:native("trywait")
	private extern function __trywait(self:nvim.type.uv.LuvSemT):Bool;

	/**
		 The same as `uv.sem_wait()` but returns immediately if the semaphore is not available.
		
		 If the semaphore's value was decremented then `true` is returned, otherwise the semaphore
		 has a value of zero and `false` is returned.
	**/
	inline public function trywait(self:nvim.type.uv.LuvSemT):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = self;
		return __trywait(self);
	}

	@:native("wait")
	private extern function __wait(self:nvim.type.uv.LuvSemT):Dynamic;

	/**
		 Decrements (locks) a semaphore, if the semaphore's value is greater than zero
		 then the value is decremented and the call returns immediately. If the semaphore's
		 value is zero then the call blocks until the semaphore's value rises above zero or
		 the call is interrupted by a signal.
	**/
	inline public function wait(self:nvim.type.uv.LuvSemT):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.uv.LuvSemT> = self;
		return __wait(self);
	}

}