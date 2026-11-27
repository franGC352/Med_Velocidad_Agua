`default_nettype none
`timescale 1ns / 1ps

/* This testbench just instantiates the module and makes some convenient wires
   that can be driven / tested by the cocotb test.py.
*/

module tb_medidor_velocidad;

    // Entradas
    reg clk;
    reg rst_n;
    reg [7:0] velocidad_in;

    // Salidas
    wire [7:0] velocidad_actual;
    wire alarma_baja;
    wire alarma_alta;

    // Instancia del medidor
    medidor_velocidad DUT (
        .clk(clk),
        .rst_n(rst_n),
        .velocidad_in(velocidad_in),
        .velocidad_actual(velocidad_actual),
        .alarma_baja(alarma_baja),
        .alarma_alta(alarma_alta)
    );

    // Generador de reloj
    initial clk = 0;
    always #5 clk = ~clk;

    // Tarea para comprobar cada velocidad
    task prueba;

        input [7:0] velocidad;
        input baja_esperada;
        input alta_esperada;

        begin

            @(negedge clk);
            velocidad_in = velocidad;

            @(posedge clk);
            #1;

            $display(
                "Velocidad: %d cm/s | Baja: %b | Alta: %b",
                velocidad_actual,
                alarma_baja,
                alarma_alta
            );

            // Verificacion automatica
            if ((velocidad_actual !== velocidad) ||
                (alarma_baja !== baja_esperada) ||
                (alarma_alta !== alta_esperada)) begin

                $fatal(1, "ERROR en velocidad %d", velocidad);

            end

        end

    endtask

    initial begin

        // Archivo para visualizar las senales
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_medidor_velocidad);

        // Condiciones iniciales
        rst_n = 0;
        velocidad_in = 0;

        #20;

        rst_n = 1;

        // Velocidad nula
        prueba(8'd0,   1'b1, 1'b0);

        // Velocidad baja
        prueba(8'd10,  1'b1, 1'b0);

        // Limite minimo
        prueba(8'd20,  1'b0, 1'b0);

        // Velocidad normal
        prueba(8'd50,  1'b0, 1'b0);
        prueba(8'd100, 1'b0, 1'b0);

        // Limite maximo
        prueba(8'd150, 1'b0, 1'b0);

        // Velocidad alta
        prueba(8'd180, 1'b0, 1'b1);
        prueba(8'd255, 1'b0, 1'b1);

        // Regreso a velocidad normal
        prueba(8'd80,  1'b0, 1'b0);

        $display("TODAS LAS PRUEBAS CORRECTAS");

        $finish;

    end

endmodule

