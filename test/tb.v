<CodeBlock language="verilog" editable>
/*
 * Autor: Francisco
 * Testbench: Medidor de velocidad del agua
 */


`timescale 1ns/1ps

module tb;

// Entradas
    reg clk;
    reg rst_n;
    reg ena;
    reg [7:0] ui_in;
    reg [7:0] uio_in;

// Salidas
    wire [7:0] uo_out;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

// Alimentacion para pruebas Gate Level
    `ifdef GL_TEST
        wire VPWR = 1'b1;
        wire VGND = 1'b0;
    `endif

// Instancia del circuito
    tt_um_medidor_velocidad user_project (

`ifdef GL_TEST
            .VPWR(VPWR),
            .VGND(VGND),
        `endif

.clk(clk),
        .rst_n(rst_n),
        .ena(ena),
        .ui_in(ui_in),
        .uio_in(uio_in),
        .uo_out(uo_out),
        .uio_out(uio_out),
        .uio_oe(uio_oe)

    );

// Archivo de simulacion
    initial begin
        $dumpfile("tb.fst");
        $dumpvars(0, tb);
        #1;
    end

endmodule

