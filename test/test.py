# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0
# Autor: Francisco
# Pruebas del medidor de velocidad del agua

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge


@cocotb.test()
async def test_project(dut):

    dut._log.info("Iniciando pruebas")

    # Generar reloj de 100 kHz
    clock = Clock(dut.clk, 10, units="us")
    cocotb.start_soon(clock.start())

    # Condiciones iniciales
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0

    await ClockCycles(dut.clk, 10)
    await FallingEdge(dut.clk)

    # Comprobar reinicio
    assert int(dut.uo_out.value) == 0
    assert int(dut.uio_out.value) == 0

    # Desactivar reinicio
    dut.rst_n.value = 1

    # Velocidad, alarma baja, alarma alta
    pruebas = [
        (0,   1, 0),
        (10,  1, 0),
        (19,  1, 0),
        (20,  0, 0),
        (50,  0, 0),
        (100, 0, 0),
        (150, 0, 0),
        (151, 0, 1),
        (180, 0, 1),
        (255, 0, 1),
        (80,  0, 0)
    ]

    for velocidad, baja, alta in pruebas:

        # Introducir velocidad
        dut.ui_in.value = velocidad

        await ClockCycles(dut.clk, 2)
        await FallingEdge(dut.clk)

        # Leer salidas
        velocidad_actual = int(dut.uo_out.value)
        alarmas = int(dut.uio_out.value)

        alarma_baja = alarmas & 1
        alarma_alta = (alarmas >> 1) & 1

        # Comprobar resultados
        assert velocidad_actual == velocidad
        assert alarma_baja == baja
        assert alarma_alta == alta
        assert int(dut.uio_oe.value) == 3

        dut._log.info(
            f"Velocidad: {velocidad_actual} cm/s | "
            f"Alarma baja: {alarma_baja} | "
            f"Alarma alta: {alarma_alta}"
        )

    dut._log.info("TODAS LAS PRUEBAS CORRECTAS")
