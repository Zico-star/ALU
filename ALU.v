module ALU_16_bit( input [15:0]A,B,input[4:0]F,input Cin,
output reg [15:0]Result,output [5:0]Status); 

wire ZF,NF,PF; 
reg CF,AF,VF;
assign Status={CF,ZF,NF,VF,PF,AF};
assign ZF= (Result ==16'b0);   //Zero flag
assign NF= Result[15];         //Negative flag
assign PF=(~^Result)  ;          //Parity flag 
       
reg [16:0]Co16;
reg [4:0]Co3;
reg [15:0]Ci16;
reg [4:0] AF_SBB;
    always@(*)  begin
	Co16=17'b0;  Co3=5'b0; 
    AF=1'b0;      VF=1'b0;       CF=1'b0;  Result=16'b0;
        case(F)
          5'b00001:     begin
            {CF,Result}=A+1;                    //INC
                Co16={1'b0,A}+16'h0001;
                Co3=1'b1+A[3:0];
                Ci16=A[14:0]+15'h0001;
            AF= Co3[4];                         //Auxiliary flag
            VF=Co16[16]^Ci16[15];               //Overflow flag
            end

            5'b00011:   begin
            {CF,Result}=A-1;                         //DEC
                Co16={1'b0,A}+16'hFFFF;       
                Co3=A[3:0]-1'b1;
                Ci16=A[14:0]+15'h7FFF;         
            AF= Co3[4];                        //Auxiliary flag
            VF= Co16[16]^Ci16[15];              //Overflow flag
            end 

            5'b00100:    begin
            {CF,Result}=A+B;                    //ADD
                Co16={1'b0,A}+B;                    
                Co3=B[3:0]+A[3:0];
                Ci16=A[14:0]+B[14:0];              
            AF= Co3[4];                          //Auxiliary flag
            VF=  Co16[16]^Ci16[15];              //Overflow flag
            
            end 

            5'b00101:   begin
            {CF,Result}=A+B+Cin;                 //ADC
                Co16={1'b0,A}+B+Cin;
                Co3=B[3:0]+A[3:0]+Cin;
                Ci16=A[14:0]+B[14:0]+Cin;
            AF= Co3[4];                          //Auxiliary flag
            VF=  Co16[16]^Ci16[15];              //Overflow flag
            
            end 

            5'b00110:    begin
            {CF,Result}=A-B;                         //SUB
                Co16={1'b0,A}+(~B)+1;           
                Co3=(~B[3:0])+A[3:0]+1;
                Ci16=A[14:0]+(~B[14:0])+1;
            AF= (A[3:0]<B[3:0]);                //Auxiliary flag
            VF=  Co16[16]^Ci16[15];             //Overflow flag
            end 

            5'b00111:    begin
            {CF,Result}=A-B-Cin;                     //SBB
                Co16={1'b0,A}+(~B)+(~Cin);
                Co3=(~B[3:0])+A[3:0]+(~Cin);
                Ci16=A[14:0]+(~B[14:0])+(~Cin);
                AF_SBB=B[3:0]+Cin;
            AF= (A[3:0]<AF_SBB);                //Auxiliary flag
            VF= Co16[16]^Ci16[15];              //Overflow flag
            end 

            5'b01000:   Result=A&B;             //AND
            5'b01001:   Result=A|B;             //OR
            5'b01010:   Result=A^B;             //XOR
            5'b01011:   Result=~A;              //NOt
        
            5'b10000:     {CF,Result}={A[15],A<<1};             //SHL
            5'b10001:     {CF,Result}={A[0],A>>1};              //SHR
            5'b10010:     {CF,Result}={A[15],A<<1};             //SAL
            5'b10011:     {CF,Result}={A[0],{A[15],A[15:1]}};   //SAR
            5'b10100:     {CF,Result}={A[15],{A[14:0],A[15]}};  //ROL
            5'b10101:     {CF,Result}={A[0],{A[0],A[15:1]}};    //ROR   
            5'b10110:     {CF,Result}={A[15],{A[14:0],Cin}};    //RCL
            5'b10111:     {CF,Result}={A[0],{Cin,A[15:1]}};     //RCR
            endcase
    end
endmodule