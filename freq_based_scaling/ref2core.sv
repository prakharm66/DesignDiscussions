// Assuming that clk_core is always greater than clk_ref
// N_core will give N_ref*clk_core/clk_ref

module ref2core(

     input logic [15:0] N_ref
    ,input logic clk_ref
    ,input logic clk_core
    ,output logic [15:0] N_core
    //,output logic n_core_vld;
    //,input logic reset 
);

logic [15:0] N_core_temp;
logic [15:0] N_ref_temp=0;

always @(posedge clk_ref) begin
//    N_core = N_core_temp;
    N_ref_temp +=1;
    if (N_ref_temp == N_ref) begin
        N_core = N_core_temp;
        N_ref_temp=0 ;    
        N_core_temp=0;
    end
end

always @(posedge clk_core) begin
        N_core_temp+=1;     
end


endmodule