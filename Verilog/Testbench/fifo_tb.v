
`timescale 1ns / 1ps

module fifo_tb;

    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    // Instantiate FIFO
    synchronous_fifo uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write task
    task write_data(input [7:0] data);
    begin
        @(negedge clk);
        wr_en = 1;
        rd_en = 0;
        data_in = data;

        @(posedge clk);
        #1;
        wr_en = 0;
    end
    endtask

    // Read task
    task read_data(input [7:0] expected);
    begin
        @(negedge clk);
        rd_en = 1;
        wr_en = 0;

        @(posedge clk);
        #1;

        if (data_out === expected)
            $display("PASS: Data = %h", data_out);
        else
            $display("FAIL: Expected = %h, Got = %h",
                     expected, data_out);

        rd_en = 0;
    end
    endtask

    integer i;

    initial begin

        clk = 0;
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        // Reset
        repeat(2) @(posedge clk);
        #1 reset = 0;

        $display("FIFO TEST STARTED");

        // Write 16 data values
        for (i = 0; i < 16; i = i + 1)
            write_data(i + 1);

        #1;
        if (full)
            $display("PASS: FIFO FULL");
        else
            $display("FAIL: FIFO FULL");

        // Read 16 data values
        for (i = 0; i < 16; i = i + 1)
            read_data(i + 1);

        #1;
        if (empty)
            $display("PASS: FIFO EMPTY");
        else
            $display("FAIL: FIFO EMPTY");

        $display("FIFO TEST COMPLETED");

        #20;
        $finish;

    end

endmodule
