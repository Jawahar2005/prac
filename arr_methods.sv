module tb;

	int arr[];

	int queue[$];
	int queue1[$];

	int result;

	int darr[bit[7:0]];

	bit[7:0] a;
		
	initial begin
		arr = new[10];

		foreach(arr[i]) begin
			arr[i] = $urandom_range(1,20);
		end
		
		$display ("array: %p", arr);

		//Sort
		arr.sort();
		$display ("sorted array: %p", arr);

		//rsort
		arr.rsort();
		$display ("Reverse Sorted array: %p", arr);

		//shuffle 
		arr.shuffle();
		$display ("Shuffled array: %p", arr);

		//Reverse
		arr.reverse();
		$display ("Reversed array: %p", arr);

		//find_first
		queue = arr.find_first with (item > 10);
		$display ("Queue: %p", queue);
		
		//find_first_index
		queue = arr.find_first_index with (item > 10);
		$display ("Queue: %p", queue);
		
		//find_last
   		queue = arr.find_last with (item >10);
		$display ("Queue: %p", queue);
	
		//find_last_index
		queue = arr.find_last_index with (item > 10);
		$display ("Queue: %p", queue);

		//min
		queue = arr.min();		
		$display ("Queue: %p", queue);

	
		//max
		queue = arr.max();
		$display ("Queue: %p", queue);

		
		//unique
		queue = arr.unique();
		$display ("Queue: %p", queue);



		//unique_index
		queue = arr.unique_index();
		$display ("Queue: %p", queue);

		//sum
		result = arr.sum();
		$display ("sum = %d",result);		

		//product
		result = arr.product();
		$display ("product = %d",result);		

		//or
		result = arr.or();
		$display ("or = %d",result);		
		
		//xor
		result = arr.xor();
		$display ("xor = %d",result);	

		//sum with
		result = arr.sum() with (item%2 == 0 ? item : 0);
		$display ("even sum = %d", result);

		//product with
		result = arr.product() with (item%2==1 ? item : 1);
		$display ("odd product = %d", result);

		queue1 = queue;
		//queue
        	while (queue.size() >0) 
			$display ("elt = %0d", queue.pop_back());	

		//Associative array
		while (queue1.size() >0 )
		darr[queue1.pop_front()]= $urandom_range(1,20);	

		//Display
		$display ("Darr = %p", darr);

		//first index
		if(darr.first(a))
			$display ("first_index = %d", a);

		
		//last index
		if(darr.last(a))
			$display ("last_index = %d", a);

		//exists
		$display (" index 4 exists = %0d", darr.exists(4));
	
		//prev
		
		a = 3;

		if(darr.prev(a))
   			 $display("Previous index = %0d", a);
		else
    			$display("No previous index");
	
		//next
		a = 3;

		if(darr.next(a))
    			$display("Next index = %0d", a);
		else
    			$display("No next index");
	
		//num
		$display ("number of elts = %0d", darr.num());
	end	
			

endmodule
