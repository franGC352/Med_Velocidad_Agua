
/*
 * Autor: Francisco
 * Proyecto: Medidor de velocidad del agua
 * Fecha: 27/11/2026
 */

`default_nettype none

module tt_um_medidor_velocidad (

    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n

);

    // Limites de velocidad en cm/s
    localparam [7:0] VEL_MIN = 8'd20;
    localparam [7:0] VEL_MAX = 8'd150;

    // Registros internos
    reg [7:0] velocidad_actual;
    reg alarma_baja;
    reg alarma_alta;

    // Procesamiento de velocidad
    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin

            velocidad_actual <= 8'd0;
            alarma_baja <= 1'b0;
            alarma_alta <= 1'b0;

        end else begin

            // Registrar velocidad actual
            velocidad_actual <= ui_in;

            // Alarma de velocidad baja
            alarma_baja <= (ui_in < VEL_MIN);

            // Alarma de velocidad alta
            alarma_alta <= (ui_in > VEL_MAX);

        end
    end

    // Salidas de velocidad
    assign uo_out = velocidad_actual;

    // Salidas de alarmas
    assign uio_out = {6'b000000, alarma_alta, alarma_baja};

    // Configurar UIO 0 y UIO 1 como salidas
    assign uio_oe = 8'b00000011;

    // Evitar advertencias por entradas no utilizadas
    wire _unused = &{ena, uio_in, 1'b0};

endmodule
