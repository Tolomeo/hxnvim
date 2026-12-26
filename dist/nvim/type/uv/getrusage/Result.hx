package nvim.type.uv.getrusage;

@:structInit class Result {
	/**
		
		 (integral unshared data size)
	**/
	extern public var idrss : Int;

	/**
		
		 (block input operations)
	**/
	extern public var inblock : Int;

	/**
		
		 (integral unshared stack size)
	**/
	extern public var isrss : Int;

	/**
		
		 (integral shared memory size)
	**/
	extern public var ixrss : Int;

	/**
		
		 (page faults (hard page faults))
	**/
	extern public var majflt : Int;

	/**
		
		 (maximum resident set size)
	**/
	extern public var maxrss : Int;

	/**
		
		 (page reclaims (soft page faults))
	**/
	extern public var minflt : Int;

	/**
		
		 (IPC messages received)
	**/
	extern public var msgrcv : Int;

	/**
		
		 (IPC messages sent)
	**/
	extern public var msgsnd : Int;

	/**
		
		 (involuntary context switches)
	**/
	extern public var nivcsw : Int;

	/**
		
		 (signals received)
	**/
	extern public var nsignals : Int;

	/**
		
		 (swaps)
	**/
	extern public var nswap : Int;

	/**
		
		 (voluntary context switches)
	**/
	extern public var nvcsw : Int;

	/**
		
		 (block output operations)
	**/
	extern public var oublock : Int;

	/**
		
		 (system CPU time used)
	**/
	extern public var stime : nvim.type.uv.getrusage.result.Time;

	/**
		
		 (user CPU time used)
	**/
	extern public var utime : nvim.type.uv.getrusage.result.Time;

}