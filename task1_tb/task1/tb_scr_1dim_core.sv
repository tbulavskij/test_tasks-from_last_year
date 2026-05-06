// Топ-модуль верификационного окружения
// скреблера(шифратора на (linear feedback shift register, LFSR)).

//  ------------------ TODO -------------------
// | В данном задании все изменения необходимо |
// | вносить в этот файл                       |
//  ------------------ TODO -------------------

module tb_scr_1dim_core ();

    parameter DATA_WIDTH    = 1;
    parameter SCR_WIDTH     = 7;


    // Определение тактового сигнала и
    // сигнала сброса.
    logic clk;
    logic kill;

    // Определение проводов, которые будут
    // подключены к портам модуля.
             logic                          scr_en;
             logic  [DATA_WIDTH-1:0]        data_in;
             logic                          data_in_en;
             logic  [SCR_WIDTH-1:0]         init_val;
             logic                          init_val_en;
             logic  [DATA_WIDTH-1:0]        data_out;
             logic                          data_out_en;
    // Подключение тестируемого модуля.
    scr_1dim_core #(
        .DATA_WIDTH      (DATA_WIDTH ),
        .SCR_WIDTH     (SCR_WIDTH)
    ) DUT (
        .clk                ( clk        ),
        .kill               ( kill       ),
        .scr_en             ( scr_en     ),
        .data_in            ( data_in    ),
        .data_in_en         ( data_in_en ),
        .init_val_en        ( init_val_en),
        .init_val           ( init_val),
        .data_out           ( data_out   ),
        .data_out_en        ( data_out_en )
    );

    initial begin
        // Настройка waveform
        // Необходимо для создание временных диаграмм 
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_scr_1dim_core); 
    end

    // Генерация тактового сигнала.
    initial begin
        clk <= 1'b0;
        forever begin
            #5 clk = ~clk;
        end
    end

    // Генерация сигнала сброса.
    initial begin
        kill <= 1'b1;
        @(posedge clk);
        kill = 1'b0;
    end

    initial begin

        //  ------------------ TODO ---------------------
        // | Тестовое воздействие необходимо писать здесь|
        //  ------------------ TODO ---------------------

        // Завершение.
        $finish();
    end

endmodule