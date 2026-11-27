/*
 * Autor: Francisco Garcia C
 * Proyecto: Medidor de velocidad del agua
 * Fecha: 27/11/2026
 */

module tt_um_medidor_velocidad (

    input wire clk,
    input wire rst_n,
    input wire [7:0] velocidad_in,

    output reg [7:0] velocidad_actual,
    output reg alarma_baja,
    output reg alarma_alta
);

    // Valores criticos de velocidad en cm/s
    parameter [7:0] VEL_MIN = 8'd20;
    parameter [7:0] VEL_MAX = 8'd150;

    // Registro de velocidad y evaluacion de alarmas
    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin

            velocidad_actual <= 8'd0;
            alarma_baja <= 1'b0;
            alarma_alta <= 1'b0;

        end else begin

            // Actualizar la velocidad del agua
            velocidad_actual <= velocidad_in;

            // Evaluar velocidad baja
            if (velocidad_in < VEL_MIN)
                alarma_baja <= 1'b1;
            else
                alarma_baja <= 1'b0;

            // Evaluar velocidad alta
            if (velocidad_in > VEL_MAX)
                alarma_alta <= 1'b1;
            else
                alarma_alta <= 1'b0;

        end
    end

endmodule
