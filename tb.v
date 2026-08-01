`include "main.v"
module prime_classifier_tb;

    reg  [5:0] N;
    wire       is_prime;

    // Instantiate Design Under Test (DUT)
    prime_classifier_6bit dut (
        .N(N),
        .is_prime(is_prime)
    );

    integer i;
    initial begin
        $display("---------------------------------");
        $display("   TESTING ALL 64 INPUT STATES   ");
        $display("---------------------------------");
        $display("Decimal | Binary | Is Prime?");
        $display("---------------------------------");

        for (i = 0; i < 64; i = i + 1) begin
            N = i[5:0];
            #10; // Wait 10 time units for evaluation
            
            if (is_prime)
                $display("   %2d   | %b |   YES (PRIME)", N, N);
            else
                $display("   %2d   | %b |   NO", N, N);
        end
        
        $display("---------------------------------");
        $finish;
        $dumpfile("dump.vcd");
        $dumpvars(0, prime_classifier_tb);

    end

endmodule