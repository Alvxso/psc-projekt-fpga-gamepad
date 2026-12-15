//-----------------------------------------------------------------------------
//
// Title       : ff2_tb
// Design      : gamepad
// Author      : a
// Company     : a
//
//-----------------------------------------------------------------------------
//
// File        : ff2_TB.v
// Generated   : Tue Dec 15 20:31:15 2026
// From        : d:\Activehdl\my_designs\gamepad\gamepad\src\TestBench\ff2_TB_settings.txt
// By          : tb_verilog.pl ver. ver 1.2s
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module ff2_TB;

    // Sygnaly sterujace (wejscia badanego modulu -> typ reg)
    reg CLK;
    reg RST;
    reg D;

    // Sygnal obserwowany (wyjscie badanego modulu -> typ wire)
    wire Q;

    // Podpiecie badanego modulu (Unit Under Test)
    ff2 uut (
        .CLK (CLK),
        .RST (RST),
        .D   (D),
        .Q   (Q)
    );

    // Generator zegara 100 MHz (okres 10 ns -> zmiana co 5 ns)
    initial begin
        CLK = 1'b0;
        forever #5 CLK = ~CLK;
    end

    // Scenariusz testowy
    initial begin
        // 1. Stan poczatkowy i aktywny reset
        RST = 1'b1;
        D   = 1'b0;
        #20;          // trzymamy reset przez 2 takty zegara

        // 2. Zwalniamy reset
        RST = 1'b0;
        #13;          // celowo czekamy 13 ns (niepodzielne przez 10 ns),
                      // zeby zmiana D wypadla asynchronicznie miedzy zboczami CLK

        // 3. Nacisniecie przycisku (D = 1)
        D = 1'b1;
        #40;          // obserwujemy, czy Q wstanie po 2 zboczach CLK

        // 4. Puszczenie przycisku (D = 0) w losowym momencie
        #4;
        D = 1'b0;
        #40;          // obserwujemy, czy Q opadnie po 2 zboczach CLK

        // 5. Koniec symulacji
        $stop;
    end

endmodule

