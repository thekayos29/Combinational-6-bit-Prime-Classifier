
module prime_classifier_6bit (
    input  wire [5:0] N,
    output wire       is_prime
);


    wire div_by_2 = ~N[0];  // Even numbers have LSB = 0

    wire [1:0] sum_even_3 = N[0] + N[2] + N[4]; // Range: 0 to 3
    wire [1:0] sum_odd_3  = N[1] + N[3] + N[5]; // Range: 0 to 3


    wire div_by_3 = (sum_even_3 == sum_odd_3) || 
                    (sum_even_3 == 2'd3 && sum_odd_3 == 2'd0) || 
                    (sum_even_3 == 2'd0 && sum_odd_3 == 2'd3);


    wire [2:0] pos_terms_5 = (N[0] + N[4]) + 2 * (N[1] + N[5]); // Range: 0 to 6
    wire [2:0] neg_terms_5 = N[2] + 2 * N[3];                  // Range: 0 to 3


    wire div_by_5 = (pos_terms_5 == neg_terms_5) || 
                    (pos_terms_5 == neg_terms_5 + 3'd5);


    wire [2:0] L_bits = N[2:0]; // Lower 3 bits
    wire [2:0] H_bits = N[5:3]; // Upper 3 bits

    wire [3:0] raw_sum_7 = L_bits + H_bits;
    // Add carry-out back to the lower 3 bits (End-Around Carry)
    wire [2:0] final_mod_7 = raw_sum_7[2:0] + raw_sum_7[3];

    wire div_by_7 = (final_mod_7 == 3'b000) || (final_mod_7 == 3'b111);


    wire is_small_prime = (N == 6'd2) || (N == 6'd3) || (N == 6'd5) || (N == 6'd7);
    wire is_zero_or_one  = (N == 6'd0) || (N == 6'd1);

    wire is_composite = div_by_2 || div_by_3 || div_by_5 || div_by_7;

    // Final Output Logic
	assign is_prime = (is_zero_or_one)  ? 1'b0 :
                  	  (is_small_prime) ? 1'b1 :
                      ~is_composite;

endmodule