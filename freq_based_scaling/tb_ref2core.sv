module tb;

    logic [15:0] N_ref;
    logic [15:0] N_core;
    logic clk_ref;
    logic clk_core;

    ref2core dut (
        .N_ref(N_ref),
        .N_core(N_core),
        .clk_ref(clk_ref),
        .clk_core(clk_core)
    );

    initial begin
        #10 clk_ref=0;
        #230 clk_core=1'b0;
        #10 N_ref = 7;
        #10000 $finish;
    end

        always begin
        #75 clk_ref = ~clk_ref;
    end

    always begin
        #10 clk_core = ~clk_core;
    end

    initial begin
        // $monitor("%t, N_ref=%d N_core=%d N_core_temp=%d, core_clk %b, nref_temp %d",$time,N_ref,N_core,dut.N_core_temp,clk_core,dut.N_ref_temp);
        $monitor("%t, N_ref=%d N_core=%d N_core_temp=%d",$time,N_ref,N_core,dut.N_core_temp);
    end
endmodule