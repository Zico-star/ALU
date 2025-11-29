module ALU_tb ;
 reg [15:0]A,B;
 reg [4:0]F;
 reg Cin;
wire  [15:0]Result;
wire [5:0]Status;

ALU_16_bit DUT (A,B,F,Cin,Result,Status);

 task assign_test_case;
    input [15:0] ta, tb;
    input [4:0] tf;
    input tc;
    input [15:0] expected_result;
    input [5:0] expected_status;
    input [15:0] test_number; 
    
    begin
        A = ta;
        B = tb;
        Cin = tc; 
        F = tf;
        #10;
        if (Result == expected_result && Status == expected_status) begin
            $display("PASS T%0d: F=%b (Result=0x%h, Status=%b)", 
                     test_number, F, Result, Status);
        end
        else begin
            $display("FAIL T%0d: F=%b. Expected R=0x%h, S=%b | Got R=0x%h, S=%b", 
                     test_number, F, expected_result, expected_status, Result, Status);
        end
        $display("--------------------------------------------------------------------------------");
    end
 endtask

initial begin 
    A = 16'h0000;
    B = 16'h0000;
    Cin = 1'b0;
    F = 5'b00000;
    #10;

    assign_test_case(16'h0011, 16'h0101, 5'b00001, 1'b1, 16'h0012, 6'b000010, 1);  //ANC

    assign_test_case(16'h0010, 16'h0000, 5'b00011, 1'b0, 16'h000F, 6'b000011, 2);   //DEC

    assign_test_case(16'h0001, 16'h0002, 5'b00100, 1'b0,  16'h0003, 6'b000010, 3);  //ADD
                     
    assign_test_case(16'h7FFF, 16'h0001, 5'b00101, 1'b0,16'h8000, 6'b001101, 4);    //ADC

    assign_test_case(16'h0001, 16'h0002, 5'b00110, 1'b0,16'hFFFF, 6'b101011, 5);    //SUB
    
    assign_test_case(16'h0003, 16'h0001, 5'b00111, 1'b1,16'h0001, 6'b000000, 6);    //SBB

    assign_test_case(16'hFFF0, 16'h000F, 5'b01000, 1'b0,16'h0000, 6'b010010, 7);    //AND

    assign_test_case(16'hFFF0, 16'h000F, 5'b01001, 1'b0,16'hFFFF, 6'b001010, 8);    //OR

    assign_test_case(16'hAAAA, 16'h5555, 5'b01010, 1'b0,16'hFFFF, 6'b001010, 9);    //XOR
                     
    assign_test_case(16'h0000, 16'h0000, 5'b01011, 1'b0, 16'hFFFF, 6'b001010, 10);  //NOT

    assign_test_case(16'h8001, 16'h0001, 5'b10000, 1'b0,16'h0002, 6'b100000, 11);   //SHL
    
    assign_test_case(16'h0002, 16'h0001, 5'b10001, 1'b0,16'h0001, 6'b000000, 12);   //SHR

    assign_test_case(16'h8001, 16'h0001, 5'b10010, 1'b0,16'h0002, 6'b100000, 13);   //SAL
    
    assign_test_case(16'h8000, 16'h0001, 5'b10011, 1'b0,16'hC000, 6'b001010, 14);   //SAR   

    assign_test_case(16'h8000, 16'h0001, 5'b10100, 1'b0,16'h0001, 6'b100000, 15);   //ROL
    
    assign_test_case(16'h0001, 16'h0001, 5'b10101, 1'b0,16'h8000, 6'b101000, 16);   //ROR

    assign_test_case(16'h8000, 16'h0001, 5'b10110, 1'b0,16'h0000, 6'b110010, 17);   //RCL
    
    assign_test_case(16'h0001, 16'h0001, 5'b10111, 1'b0,16'h0000, 6'b110010, 18);   //RCR
    
    assign_test_case(16'hABCD, 16'h0000, 5'b00000, 1'b0,16'h0000, 6'b010010, 19);    // N/A 

    
    #10;
    $stop;
 end
endmodule
