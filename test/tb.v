
`timescale 1ns / 1ps

/*
 * Autor: Francisco
 * Testbench: Medidor de velocidad del agua
 */

module tb;

    // Entradas del circuito
    reg clk;
    reg rst_n;
    reg ena;

    reg [7:0] ui_in;
    reg [7:0] uio_in;

    // Salidas del circuito
    wire [7:0] uo_out;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

    // Redes de alimentacion para Gate Level
`ifdef GL_TEST
    supply1 VPWR;
    supply0 VGND;
`endif

    // Instancia del circuito principal
    tt_um_medidor_velocidad user_project (

`ifdef GL_TEST
        .VPWR(VPWR),
        .VGND(VGND),
`endif

        .ui_in(ui_in),
        .uo_out(uo_out),
        .uio_in(uio_in),
        .uio_out(uio_out),
        .uio_oe(uio_oe),
        .ena(ena),
        .clk(clk),
        .rst_n(rst_n)

    );

    // Archivo para visualizar las senales
    initial begin
        $dumpfile("tb.fst");
        $dumpvars(0, tb);
        #1;
    end

endmodule
