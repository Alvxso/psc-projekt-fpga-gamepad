`timescale 1ns / 1ps

module debouncer_TB;

    // Sygnaly sterujace
    reg CLK;
    reg RST;
    reg IN;

    // Sygnal wyjsciowy
    wire OUT;

    // Instancja debouncera z malym parametrem pod szybka symulacje (5 taktow = 50 ns)
    debouncer #(
        .DEBOUNCE_CYCLE(5)
    ) uut (
        .CLK (CLK),
        .RST (RST),
        .IN  (IN),
        .OUT (OUT)
    );

    // Zegar 100 MHz (okres 10 ns)
    initial begin
        CLK = 1'b0;
        forever #5 CLK = ~CLK;
    end

    // Scenariusz testowy: drgania stykow przy wciskaniu i puszczaniu
    initial begin
        // 1. Reset poczatkowy
        RST = 1'b1;
        IN  = 1'b0;
        #20;
        RST = 1'b0;
        #20;

        // 2. Drgania stykow przy wciskaniu (krotsze niz 5 taktow -> OUT musi zostac 0)
        IN = 1'b1; #20;  // 2 takty
        IN = 1'b0; #10;  // 1 takt (licznik sie zeruje)
        IN = 1'b1; #30;  // 3 takty
        IN = 1'b0; #10;  // 1 takt (licznik znow sie zeruje)

        // 3. Stabilne wcisniecie (trwa 8 taktow -> po 5 taktach OUT przejdzie na 1)
        IN = 1'b1;
        #80;

        // 4. Krotkie zaklocenie podczas trzymania przycisku (OUT musi zostac 1)
        IN = 1'b0; #20;  // 2 takty
        IN = 1'b1; #30;  // powrot do 1 (licznik sie zeruje)

        // 5. Stabilne puszczenie przycisku (trwa 8 taktow -> po 5 taktach OUT przejdzie na 0)
        IN = 1'b0;
        #80;

        // 6. Koniec symulacji
        $stop;
    end

endmodule
