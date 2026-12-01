`ifdef COCOTB_SIM
    `define COCOTB_CODE(name) \
        string __top_module; \
        string __vcd_file; \
        initial begin \
            if ($value$plusargs("TOP_MODULE=%s", __top_module) && __top_module == `"name`" && $value$plusargs("VCD_FILENAME=%s", __vcd_file)) begin \
                $dumpfile (__vcd_file); \
                $dumpvars (0, \name ); \
            end \
        end
`else
    `define COCOTB_CODE(name)
`endif


module \std::cdc::sync2[2081]  (
        input clk_i,
        input input_i,
        output output__
    );
    `COCOTB_CODE( std::cdc::sync2[2081] )
    logic \clk ;
    assign \clk  = clk_i;
    logic \input ;
    assign \input  = input_i;
    (* src = "<compiler dir>/stdlib/cdc.spade:14,14" *)
    reg \sync1 ;
    (* src = "<compiler dir>/stdlib/cdc.spade:15,14" *)
    reg \sync2 ;
    always @(posedge \clk ) begin
        \sync1  <= \input ;
    end
    always @(posedge \clk ) begin
        \sync2  <= \sync1 ;
    end
    assign output__ = \sync2 ;
endmodule


module \std::cdc::sync2_bool  (
        input clk_i,
        input input_i,
        output output__
    );
    `COCOTB_CODE( std::cdc::sync2_bool )
    logic \clk ;
    assign \clk  = clk_i;
    logic \input ;
    assign \input  = input_i;
    (* src = "<compiler dir>/stdlib/cdc.spade:31,14" *)
    logic _e_496;
    (* src = "<compiler dir>/stdlib/cdc.spade:31,14" *)
    
    \std::cdc::sync2[2081]  \sync2_0 (.clk_i(\clk ), .input_i(\input ), .output__(_e_496));
    assign output__ = _e_496;
endmodule


module \std::conv::tri_to_bool  (
        input t_i,
        output output__
    );
    `COCOTB_CODE( std::conv::tri_to_bool )
    logic \t ;
    assign \t  = t_i;
    (* src = "<compiler dir>/stdlib/conv.spade:80,5" *)
    logic _e_786;
    (* src = "<compiler dir>/stdlib/conv.spade:80,5" *)
    
    \std::conv::impl#13::as_bool  \as_bool_0 (.self_i(\t ), .output__(_e_786));
    assign output__ = _e_786;
endmodule


module \std::io::rising_edge  (
        input clk_i,
        input value_i,
        output output__
    );
    `COCOTB_CODE( std::io::rising_edge )
    logic \clk ;
    assign \clk  = clk_i;
    logic \value ;
    assign \value  = value_i;
    (* src = "<compiler dir>/stdlib/io.spade:12,14" *)
    reg \old_value ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3382;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3381;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1028;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3394;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3395;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3393;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1026;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3382 = {\old_value };
    assign _e_3381 = ~_e_3382;
    assign _e_1028 = _e_3381;
    assign _e_3394 = {\value };
    assign _e_3395 = {_e_1028};
    assign _e_3393 = _e_3394 & _e_3395;
    assign _e_1026 = _e_3393;
    assign output__ = _e_1026;
endmodule


module \std::io::falling_edge  (
        input clk_i,
        input value_i,
        output output__
    );
    `COCOTB_CODE( std::io::falling_edge )
    logic \clk ;
    assign \clk  = clk_i;
    logic \value ;
    assign \value  = value_i;
    (* src = "<compiler dir>/stdlib/io.spade:27,14" *)
    reg \old_value ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3408;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3407;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1035;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3420;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3421;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3419;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1034;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3408 = {\value };
    assign _e_3407 = ~_e_3408;
    assign _e_1035 = _e_3407;
    assign _e_3420 = {_e_1035};
    assign _e_3421 = {\old_value };
    assign _e_3419 = _e_3420 & _e_3421;
    assign _e_1034 = _e_3419;
    assign output__ = _e_1034;
endmodule


module \pmac::mac::mac  (
        input clk_i,
        input rst_n_i,
        input en_n_i,
        input[7:0] bias_i,
        input[7:0] di_a_i,
        input[7:0] di_b_i,
        output[23:0] out_o,
        input oe_i
    );
    `COCOTB_CODE( pmac::mac::mac )
    logic \clk ;
    assign \clk  = clk_i;
    logic \rst_n ;
    assign \rst_n  = rst_n_i;
    logic \en_n ;
    assign \en_n  = en_n_i;
    logic[7:0] \bias ;
    assign \bias  = bias_i;
    logic[7:0] \di_a ;
    assign \di_a  = di_a_i;
    logic[7:0] \di_b ;
    assign \di_b  = di_b_i;
    logic[23:0] \out_mut ;
    assign out_o = \out_mut ;
    logic \oe ;
    assign \oe  = oe_i;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3434;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3433;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1842;
    localparam[15:0] _e_1844 = 0;
    (* src = "src/mac.spade:12,50" *)
    logic[15:0] _e_1845;
    (* src = "src/mac.spade:12,14" *)
    reg[15:0] \product ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3446;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3445;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1850;
    localparam[7:0] _e_1852 = 0;
    (* src = "src/mac.spade:13,14" *)
    reg[7:0] \bias_reg ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3458;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3457;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1856;
    localparam[0:0] _e_1858 = 1;
    (* src = "src/mac.spade:14,14" *)
    reg \en_n_reg ;
    (* src = "src/mac.spade:16,24" *)
    logic[23:0] _e_1861;
    (* src = "src/mac.spade:16,40" *)
    logic[23:0] _e_1863;
    (* src = "src/mac.spade:16,24" *)
    logic[24:0] \sum ;
    (* src = "src/mac.spade:17,25" *)
    logic[23:0] \term ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3470;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3469;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1871;
    localparam[23:0] _e_1873 = 0;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3482;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3481;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1875;
    (* src = "src/mac.spade:20,15" *)
    logic[24:0] _e_1879;
    (* src = "src/mac.spade:20,9" *)
    logic[23:0] _e_1878;
    (* src = "src/mac.spade:19,46" *)
    logic[23:0] _e_1874;
    (* src = "src/mac.spade:19,14" *)
    reg[23:0] \acc ;
    localparam[23:0] _e_1890 = 0;
    (* src = "src/mac.spade:25,15" *)
    logic[23:0] _e_1885;
    assign _e_3434 = {\rst_n };
    assign _e_3433 = ~_e_3434;
    assign _e_1842 = _e_3433;
    assign _e_1845 = $signed(\di_a ) * $signed(\di_b );
    always @(posedge \clk ) begin
        if (_e_1842) begin
            \product  <= _e_1844;
        end
        else begin
            \product  <= _e_1845;
        end
    end
    assign _e_3446 = {\rst_n };
    assign _e_3445 = ~_e_3446;
    assign _e_1850 = _e_3445;
    always @(posedge \clk ) begin
        if (_e_1850) begin
            \bias_reg  <= _e_1852;
        end
        else begin
            \bias_reg  <= \bias ;
        end
    end
    assign _e_3458 = {\rst_n };
    assign _e_3457 = ~_e_3458;
    assign _e_1856 = _e_3457;
    always @(posedge \clk ) begin
        if (_e_1856) begin
            \en_n_reg  <= _e_1858;
        end
        else begin
            \en_n_reg  <= \en_n ;
        end
    end
    assign _e_1861 = {{ 8 { \product [15] }}, \product };
    assign _e_1863 = {{ 16 { \bias_reg [7] }}, \bias_reg };
    assign \sum  = $signed(_e_1861) + $signed(_e_1863);
    assign \term  = \sum [23:0];
    assign _e_3470 = {\rst_n };
    assign _e_3469 = ~_e_3470;
    assign _e_1871 = _e_3469;
    assign _e_3482 = {\en_n_reg };
    assign _e_3481 = ~_e_3482;
    assign _e_1875 = _e_3481;
    assign _e_1879 = $signed(\acc ) + $signed(\term );
    assign _e_1878 = _e_1879[23:0];
    assign _e_1874 = _e_1875 ? _e_1878 : \acc ;
    always @(posedge \clk ) begin
        if (_e_1871) begin
            \acc  <= _e_1873;
        end
        else begin
            \acc  <= _e_1874;
        end
    end
    assign _e_1885 = \oe  ? \acc  : _e_1890;
    assign \out_mut  = _e_1885;
    
    
endmodule


module \pmac::sipo::sipo  (
        input clk_i,
        input rst_n_i,
        input en_n_i,
        input[3:0] sdi_i,
        output[23:0] output__
    );
    `COCOTB_CODE( pmac::sipo::sipo )
    logic \clk ;
    assign \clk  = clk_i;
    logic \rst_n ;
    assign \rst_n  = rst_n_i;
    logic \en_n ;
    assign \en_n  = en_n_i;
    logic[3:0] \sdi ;
    assign \sdi  = sdi_i;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3500;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3499;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1895;
    localparam[23:0] _e_1897 = 0;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3512;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3511;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1899;
    localparam[23:0] _e_1905 = 4;
    (* src = "src/sipo.spade:8,58" *)
    logic[23:0] _e_1903;
    logic[23:0] _e_1906;
    logic[23:0] \lhs ;
    logic[23:0] \rhs ;
    (* src = "<compiler dir>/core/ops.spade:419,34" *)
    logic[23:0] _e_3525;
    logic[23:0] _e_1902;
    (* src = "src/sipo.spade:8,47" *)
    logic[23:0] _e_1898;
    (* src = "src/sipo.spade:8,14" *)
    reg[23:0] \rdr ;
    assign _e_3500 = {\rst_n };
    assign _e_3499 = ~_e_3500;
    assign _e_1895 = _e_3499;
    assign _e_3512 = {\en_n };
    assign _e_3511 = ~_e_3512;
    assign _e_1899 = _e_3511;
    assign _e_1903 = \rdr  << _e_1905;
    assign _e_1906 = {20'b0, \sdi };
    assign \lhs  = _e_1903;
    assign \rhs  = _e_1906;
    assign _e_3525 = \lhs  | \rhs ;
    assign _e_1902 = _e_3525;
    assign _e_1898 = _e_1899 ? _e_1902 : \rdr ;
    always @(posedge \clk ) begin
        if (_e_1895) begin
            \rdr  <= _e_1897;
        end
        else begin
            \rdr  <= _e_1898;
        end
    end
    assign output__ = \rdr ;
endmodule


module serial (
        input clk,
        input rst_n,
        input en_n,
        input[15:0] p_in,
        output[7:0] p_out,
        output[15:0] rdr,
        input[7:0] tdr
    );
    `COCOTB_CODE( serial )
    logic[7:0] \p_out_mut ;
    assign p_out = \p_out_mut ;
    logic[15:0] \rdr_mut ;
    assign rdr = \rdr_mut ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3536;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3535;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1914;
    localparam[7:0] _e_1916 = 0;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3548;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3547;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1918;
    (* src = "src/serial.spade:11,43" *)
    logic[7:0] _e_1917;
    (* src = "src/serial.spade:11,14" *)
    reg[7:0] \p_out_reg ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3560;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3559;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1926;
    localparam[15:0] _e_1928 = 0;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3572;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3571;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1930;
    (* src = "src/serial.spade:12,41" *)
    logic[15:0] _e_1929;
    (* src = "src/serial.spade:12,14" *)
    reg[15:0] \rdr_reg ;
    assign _e_3536 = {\rst_n };
    assign _e_3535 = ~_e_3536;
    assign _e_1914 = _e_3535;
    assign _e_3548 = {\en_n };
    assign _e_3547 = ~_e_3548;
    assign _e_1918 = _e_3547;
    assign _e_1917 = _e_1918 ? \tdr  : \p_out_reg ;
    always @(posedge \clk ) begin
        if (_e_1914) begin
            \p_out_reg  <= _e_1916;
        end
        else begin
            \p_out_reg  <= _e_1917;
        end
    end
    assign _e_3560 = {\rst_n };
    assign _e_3559 = ~_e_3560;
    assign _e_1926 = _e_3559;
    assign _e_3572 = {\en_n };
    assign _e_3571 = ~_e_3572;
    assign _e_1930 = _e_3571;
    assign _e_1929 = _e_1930 ? \p_in  : \rdr_reg ;
    always @(posedge \clk ) begin
        if (_e_1926) begin
            \rdr_reg  <= _e_1928;
        end
        else begin
            \rdr_reg  <= _e_1929;
        end
    end
    assign \p_out_mut  = \p_out_reg ;
    
    assign \rdr_mut  = \rdr_reg ;
    
    
endmodule


module \pmac::tdr_mux::tdr_mux  (
        input clk_i,
        input rst_n_i,
        input load_n_i,
        input[23:0] r0_i,
        input[23:0] r1_i,
        input[23:0] r2_i,
        input[23:0] r3_i,
        input[2:0] byte_sel_i,
        output[15:0] output__
    );
    `COCOTB_CODE( pmac::tdr_mux::tdr_mux )
    logic \clk ;
    assign \clk  = clk_i;
    logic \rst_n ;
    assign \rst_n  = rst_n_i;
    logic \load_n ;
    assign \load_n  = load_n_i;
    logic[23:0] \r0 ;
    assign \r0  = r0_i;
    logic[23:0] \r1 ;
    assign \r1  = r1_i;
    logic[23:0] \r2 ;
    assign \r2  = r2_i;
    logic[23:0] \r3 ;
    assign \r3  = r3_i;
    logic[2:0] \byte_sel ;
    assign \byte_sel  = byte_sel_i;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3596;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3595;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1945;
    localparam[95:0] _e_1947 = 96'd0;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3608;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3607;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1949;
    (* src = "src/tdr_mux.spade:11,65" *)
    logic[23:0] _e_1956;
    logic[95:0] _e_1955;
    (* src = "src/tdr_mux.spade:11,88" *)
    logic[23:0] _e_1960;
    logic[95:0] _e_1959;
    localparam[95:0] _e_1962 = 96'd24;
    (* src = "src/tdr_mux.spade:11,82" *)
    logic[95:0] _e_1958;
    logic[95:0] \lhs ;
    logic[95:0] \rhs ;
    (* src = "<compiler dir>/core/ops.spade:419,34" *)
    logic[95:0] _e_3621;
    logic[95:0] _e_1954;
    (* src = "src/tdr_mux.spade:11,117" *)
    logic[23:0] _e_1965;
    logic[95:0] _e_1964;
    localparam[95:0] _e_1967 = 96'd48;
    (* src = "src/tdr_mux.spade:11,111" *)
    logic[95:0] _e_1963;
    logic[95:0] lhs_n1;
    logic[95:0] rhs_n1;
    (* src = "<compiler dir>/core/ops.spade:419,34" *)
    logic[95:0] _e_3633;
    logic[95:0] _e_1953;
    (* src = "src/tdr_mux.spade:11,146" *)
    logic[23:0] _e_1970;
    logic[95:0] _e_1969;
    localparam[95:0] _e_1972 = 96'd72;
    (* src = "src/tdr_mux.spade:11,140" *)
    logic[95:0] _e_1968;
    logic[95:0] lhs_n2;
    logic[95:0] rhs_n2;
    (* src = "<compiler dir>/core/ops.spade:419,34" *)
    logic[95:0] _e_3645;
    logic[95:0] _e_1952;
    (* src = "src/tdr_mux.spade:11,47" *)
    logic[95:0] _e_1948;
    (* src = "src/tdr_mux.spade:11,14" *)
    reg[95:0] \tdr ;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_1977;
    localparam[2:0] _e_3266 = 0;
    logic _e_3265;
    (* src = "src/tdr_mux.spade:12,40" *)
    logic[7:0] _e_1979;
    localparam[95:0] _e_1984 = 96'd8;
    (* src = "src/tdr_mux.spade:12,58" *)
    logic[95:0] _e_1982;
    (* src = "src/tdr_mux.spade:12,52" *)
    logic[7:0] _e_1981;
    (* src = "src/tdr_mux.spade:12,39" *)
    logic[15:0] _e_1978;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_1985;
    localparam[2:0] _e_3273 = 1;
    logic _e_3272;
    localparam[95:0] _e_1990 = 96'd16;
    (* src = "src/tdr_mux.spade:12,82" *)
    logic[95:0] _e_1988;
    (* src = "src/tdr_mux.spade:12,76" *)
    logic[7:0] _e_1987;
    localparam[95:0] _e_1994 = 96'd24;
    (* src = "src/tdr_mux.spade:12,100" *)
    logic[95:0] _e_1992;
    (* src = "src/tdr_mux.spade:12,94" *)
    logic[7:0] _e_1991;
    (* src = "src/tdr_mux.spade:12,75" *)
    logic[15:0] _e_1986;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_1995;
    localparam[2:0] _e_3278 = 2;
    logic _e_3275;
    localparam[95:0] _e_2000 = 96'd32;
    (* src = "src/tdr_mux.spade:12,125" *)
    logic[95:0] _e_1998;
    (* src = "src/tdr_mux.spade:12,119" *)
    logic[7:0] _e_1997;
    localparam[95:0] _e_2004 = 96'd40;
    (* src = "src/tdr_mux.spade:12,143" *)
    logic[95:0] _e_2002;
    (* src = "src/tdr_mux.spade:12,137" *)
    logic[7:0] _e_2001;
    (* src = "src/tdr_mux.spade:12,118" *)
    logic[15:0] _e_1996;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_2005;
    localparam[2:0] _e_3281 = 3;
    logic _e_3280;
    localparam[95:0] _e_2010 = 96'd48;
    (* src = "src/tdr_mux.spade:12,168" *)
    logic[95:0] _e_2008;
    (* src = "src/tdr_mux.spade:12,162" *)
    logic[7:0] _e_2007;
    localparam[95:0] _e_2014 = 96'd56;
    (* src = "src/tdr_mux.spade:12,186" *)
    logic[95:0] _e_2012;
    (* src = "src/tdr_mux.spade:12,180" *)
    logic[7:0] _e_2011;
    (* src = "src/tdr_mux.spade:12,161" *)
    logic[15:0] _e_2006;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_2015;
    localparam[2:0] _e_3286 = 4;
    logic _e_3285;
    localparam[95:0] _e_2020 = 96'd64;
    (* src = "src/tdr_mux.spade:12,211" *)
    logic[95:0] _e_2018;
    (* src = "src/tdr_mux.spade:12,205" *)
    logic[7:0] _e_2017;
    localparam[95:0] _e_2024 = 96'd72;
    (* src = "src/tdr_mux.spade:12,229" *)
    logic[95:0] _e_2022;
    (* src = "src/tdr_mux.spade:12,223" *)
    logic[7:0] _e_2021;
    (* src = "src/tdr_mux.spade:12,204" *)
    logic[15:0] _e_2016;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] _e_2025;
    localparam[2:0] _e_3289 = 5;
    logic _e_3288;
    localparam[95:0] _e_2030 = 96'd80;
    (* src = "src/tdr_mux.spade:12,254" *)
    logic[95:0] _e_2028;
    (* src = "src/tdr_mux.spade:12,248" *)
    logic[7:0] _e_2027;
    localparam[95:0] _e_2034 = 96'd88;
    (* src = "src/tdr_mux.spade:12,272" *)
    logic[95:0] _e_2032;
    (* src = "src/tdr_mux.spade:12,266" *)
    logic[7:0] _e_2031;
    (* src = "src/tdr_mux.spade:12,247" *)
    logic[15:0] _e_2026;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[2:0] \_ ;
    localparam[0:0] _e_3291 = 1;
    localparam[7:0] _e_2037 = 0;
    localparam[7:0] _e_2038 = 0;
    (* src = "src/tdr_mux.spade:12,290" *)
    logic[15:0] _e_2036;
    (* src = "src/tdr_mux.spade:12,18" *)
    logic[15:0] \result ;
    assign _e_3596 = {\rst_n };
    assign _e_3595 = ~_e_3596;
    assign _e_1945 = _e_3595;
    assign _e_3608 = {\load_n };
    assign _e_3607 = ~_e_3608;
    assign _e_1949 = _e_3607;
    (* src = "src/tdr_mux.spade:11,65" *)
    
    \std::conv::impl#14::as_uint[2088]  \as_uint_0 (.self_i(\r0 ), .output__(_e_1956));
    assign _e_1955 = {72'b0, _e_1956};
    (* src = "src/tdr_mux.spade:11,88" *)
    
    \std::conv::impl#14::as_uint[2088]  \as_uint_1 (.self_i(\r1 ), .output__(_e_1960));
    assign _e_1959 = {72'b0, _e_1960};
    assign _e_1958 = _e_1959 << _e_1962;
    assign \lhs  = _e_1955;
    assign \rhs  = _e_1958;
    assign _e_3621 = \lhs  | \rhs ;
    assign _e_1954 = _e_3621;
    (* src = "src/tdr_mux.spade:11,117" *)
    
    \std::conv::impl#14::as_uint[2088]  \as_uint_2 (.self_i(\r2 ), .output__(_e_1965));
    assign _e_1964 = {72'b0, _e_1965};
    assign _e_1963 = _e_1964 << _e_1967;
    assign lhs_n1 = _e_1954;
    assign rhs_n1 = _e_1963;
    assign _e_3633 = lhs_n1 | rhs_n1;
    assign _e_1953 = _e_3633;
    (* src = "src/tdr_mux.spade:11,146" *)
    
    \std::conv::impl#14::as_uint[2088]  \as_uint_3 (.self_i(\r3 ), .output__(_e_1970));
    assign _e_1969 = {72'b0, _e_1970};
    assign _e_1968 = _e_1969 << _e_1972;
    assign lhs_n2 = _e_1953;
    assign rhs_n2 = _e_1968;
    assign _e_3645 = lhs_n2 | rhs_n2;
    assign _e_1952 = _e_3645;
    assign _e_1948 = _e_1949 ? _e_1952 : \tdr ;
    always @(posedge \clk ) begin
        if (_e_1945) begin
            \tdr  <= _e_1947;
        end
        else begin
            \tdr  <= _e_1948;
        end
    end
    
    assign _e_3265 = _e_1977 == _e_3266;
    assign _e_1979 = \tdr [7:0];
    assign _e_1982 = \tdr  >> _e_1984;
    assign _e_1981 = _e_1982[7:0];
    assign _e_1978 = {_e_1979, _e_1981};
    
    assign _e_3272 = _e_1985 == _e_3273;
    assign _e_1988 = \tdr  >> _e_1990;
    assign _e_1987 = _e_1988[7:0];
    assign _e_1992 = \tdr  >> _e_1994;
    assign _e_1991 = _e_1992[7:0];
    assign _e_1986 = {_e_1987, _e_1991};
    
    assign _e_3275 = _e_1995 == _e_3278;
    assign _e_1998 = \tdr  >> _e_2000;
    assign _e_1997 = _e_1998[7:0];
    assign _e_2002 = \tdr  >> _e_2004;
    assign _e_2001 = _e_2002[7:0];
    assign _e_1996 = {_e_1997, _e_2001};
    
    assign _e_3280 = _e_2005 == _e_3281;
    assign _e_2008 = \tdr  >> _e_2010;
    assign _e_2007 = _e_2008[7:0];
    assign _e_2012 = \tdr  >> _e_2014;
    assign _e_2011 = _e_2012[7:0];
    assign _e_2006 = {_e_2007, _e_2011};
    
    assign _e_3285 = _e_2015 == _e_3286;
    assign _e_2018 = \tdr  >> _e_2020;
    assign _e_2017 = _e_2018[7:0];
    assign _e_2022 = \tdr  >> _e_2024;
    assign _e_2021 = _e_2022[7:0];
    assign _e_2016 = {_e_2017, _e_2021};
    
    assign _e_3288 = _e_2025 == _e_3289;
    assign _e_2028 = \tdr  >> _e_2030;
    assign _e_2027 = _e_2028[7:0];
    assign _e_2032 = \tdr  >> _e_2034;
    assign _e_2031 = _e_2032[7:0];
    assign _e_2026 = {_e_2027, _e_2031};
    
    assign _e_2036 = {_e_2037, _e_2038};
    always_comb begin
        priority casez ({_e_3265, _e_3272, _e_3275, _e_3280, _e_3285, _e_3288, _e_3291})
            7'b1??????: \result  = _e_1978;
            7'b01?????: \result  = _e_1986;
            7'b001????: \result  = _e_1996;
            7'b0001???: \result  = _e_2006;
            7'b00001??: \result  = _e_2016;
            7'b000001?: \result  = _e_2026;
            7'b0000001: \result  = _e_2036;
            7'b?: \result  = 16'dx;
        endcase
    end
    assign _e_1977 = \byte_sel ;
    assign _e_1985 = \byte_sel ;
    assign _e_1995 = \byte_sel ;
    assign _e_2005 = \byte_sel ;
    assign _e_2015 = \byte_sel ;
    assign _e_2025 = \byte_sel ;
    assign \_  = \byte_sel ;
    assign output__ = \result ;
endmodule


module \pmac::controller::controller  (
        input[7:0] ui_in_i,
        input clk_i,
        input rst_n_i,
        output[7:0] output__
    );
    `COCOTB_CODE( pmac::controller::controller )
    logic[7:0] \ui_in ;
    assign \ui_in  = ui_in_i;
    logic \clk ;
    assign \clk  = clk_i;
    logic \rst_n ;
    assign \rst_n  = rst_n_i;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3656;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3655;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_2044;
    localparam[7:0] _e_2046 = 0;
    localparam[3:0] _e_2050 = 6;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2048;
    (* src = "src/controller.spade:8,46" *)
    logic[7:0] _e_2047;
    (* src = "src/controller.spade:8,14" *)
    reg[7:0] \cmd ;
    (* src = "src/controller.spade:9,29" *)
    logic[1:0] \cmd_bits ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3674;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3673;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_2060;
    localparam[3:0] _e_2062 = 0;
    localparam[3:0] _e_2067 = 7;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2065;
    localparam[1:0] _e_2070 = 2;
    (* src = "<compiler dir>/core/ops.spade:58,9" *)
    logic _e_2068;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3698;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3699;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3697;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_2064;
    localparam[3:0] _e_2072 = 0;
    localparam[3:0] _e_2076 = 14;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2074;
    localparam[3:0] _e_2078 = 0;
    localparam[3:0] _e_2083 = 1;
    (* src = "src/controller.spade:10,127" *)
    logic[4:0] _e_2081;
    (* src = "src/controller.spade:10,121" *)
    logic[3:0] _e_2080;
    (* src = "src/controller.spade:10,93" *)
    logic[3:0] _e_2073;
    (* src = "src/controller.spade:10,48" *)
    logic[3:0] _e_2063;
    (* src = "src/controller.spade:10,14" *)
    reg[3:0] \cycle ;
    localparam[3:0] _e_2087 = 6;
    (* src = "<compiler dir>/core/ops.spade:500,9" *)
    logic _e_2085;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3724;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3723;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic \sipo_en_n ;
    localparam[3:0] _e_2093 = 7;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2091;
    localparam[1:0] _e_2096 = 3;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2094;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3748;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3749;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3747;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_2090;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3762;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3761;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic \mac_en_n ;
    localparam[3:0] _e_2101 = 7;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2099;
    localparam[1:0] _e_2104 = 1;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2102;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3786;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3787;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3785;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic \clr ;
    localparam[3:0] _e_2110 = 7;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2108;
    localparam[1:0] _e_2113 = 2;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2111;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3812;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3813;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3811;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_2107;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3826;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3825;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic \tdr_load_n ;
    localparam[3:0] _e_2118 = 8;
    (* src = "<compiler dir>/core/ops.spade:515,9" *)
    logic _e_2116;
    localparam[3:0] _e_2121 = 13;
    (* src = "<compiler dir>/core/ops.spade:505,9" *)
    logic _e_2119;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3850;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3851;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3849;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic \out_mode ;
    localparam[3:0] _e_2126 = 8;
    (* src = "src/controller.spade:19,35" *)
    logic[4:0] _e_2124;
    (* src = "src/controller.spade:19,29" *)
    logic[2:0] \byte_sel ;
    (* src = "src/controller.spade:22,5" *)
    logic[7:0] _e_2128;
    assign _e_3656 = {\rst_n };
    assign _e_3655 = ~_e_3656;
    assign _e_2044 = _e_3655;
    assign _e_2048 = \cycle  == _e_2050;
    assign _e_2047 = _e_2048 ? \ui_in  : \cmd ;
    always @(posedge \clk ) begin
        if (_e_2044) begin
            \cmd  <= _e_2046;
        end
        else begin
            \cmd  <= _e_2047;
        end
    end
    assign \cmd_bits  = \cmd [1:0];
    assign _e_3674 = {\rst_n };
    assign _e_3673 = ~_e_3674;
    assign _e_2060 = _e_3673;
    assign _e_2065 = \cycle  == _e_2067;
    assign _e_2068 = \cmd_bits  != _e_2070;
    assign _e_3698 = {_e_2065};
    assign _e_3699 = {_e_2068};
    assign _e_3697 = _e_3698 & _e_3699;
    assign _e_2064 = _e_3697;
    assign _e_2074 = \cycle  == _e_2076;
    assign _e_2081 = \cycle  + _e_2083;
    assign _e_2080 = _e_2081[3:0];
    assign _e_2073 = _e_2074 ? _e_2078 : _e_2080;
    assign _e_2063 = _e_2064 ? _e_2072 : _e_2073;
    always @(posedge \clk ) begin
        if (_e_2060) begin
            \cycle  <= _e_2062;
        end
        else begin
            \cycle  <= _e_2063;
        end
    end
    assign _e_2085 = \cycle  < _e_2087;
    assign _e_3724 = {_e_2085};
    assign _e_3723 = ~_e_3724;
    assign \sipo_en_n  = _e_3723;
    assign _e_2091 = \cycle  == _e_2093;
    assign _e_2094 = \cmd_bits  == _e_2096;
    assign _e_3748 = {_e_2091};
    assign _e_3749 = {_e_2094};
    assign _e_3747 = _e_3748 & _e_3749;
    assign _e_2090 = _e_3747;
    assign _e_3762 = {_e_2090};
    assign _e_3761 = ~_e_3762;
    assign \mac_en_n  = _e_3761;
    assign _e_2099 = \cycle  == _e_2101;
    assign _e_2102 = \cmd_bits  == _e_2104;
    assign _e_3786 = {_e_2099};
    assign _e_3787 = {_e_2102};
    assign _e_3785 = _e_3786 & _e_3787;
    assign \clr  = _e_3785;
    assign _e_2108 = \cycle  == _e_2110;
    assign _e_2111 = \cmd_bits  == _e_2113;
    assign _e_3812 = {_e_2108};
    assign _e_3813 = {_e_2111};
    assign _e_3811 = _e_3812 & _e_3813;
    assign _e_2107 = _e_3811;
    assign _e_3826 = {_e_2107};
    assign _e_3825 = ~_e_3826;
    assign \tdr_load_n  = _e_3825;
    assign _e_2116 = \cycle  >= _e_2118;
    assign _e_2119 = \cycle  <= _e_2121;
    assign _e_3850 = {_e_2116};
    assign _e_3851 = {_e_2119};
    assign _e_3849 = _e_3850 & _e_3851;
    assign \out_mode  = _e_3849;
    assign _e_2124 = \cycle  - _e_2126;
    assign \byte_sel  = _e_2124[2:0];
    assign _e_2128 = {\sipo_en_n , \mac_en_n , \clr , \tdr_load_n , \out_mode , \byte_sel };
    assign output__ = _e_2128;
endmodule


module \pmac::op_select::op_select  (
        input[23:0] rdr_i,
        input[7:0] cmd_i,
        output[25:0] output__
    );
    `COCOTB_CODE( pmac::op_select::op_select )
    logic[23:0] \rdr ;
    assign \rdr  = rdr_i;
    logic[7:0] \cmd ;
    assign \cmd  = cmd_i;
    localparam[23:0] _e_2139 = 16;
    (* src = "src/op_select.spade:4,28" *)
    logic[23:0] _e_2137;
    (* src = "src/op_select.spade:4,22" *)
    logic[7:0] \a ;
    localparam[23:0] _e_2144 = 8;
    (* src = "src/op_select.spade:5,28" *)
    logic[23:0] _e_2142;
    (* src = "src/op_select.spade:5,22" *)
    logic[7:0] \b ;
    (* src = "src/op_select.spade:6,22" *)
    logic[7:0] \c ;
    (* src = "src/op_select.spade:7,29" *)
    logic[1:0] \cmd_bits ;
    localparam[1:0] _e_2155 = 0;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2153;
    (* src = "src/op_select.spade:11,42" *)
    logic[1:0] _e_2157;
    localparam[1:0] _e_2161 = 1;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2159;
    (* src = "src/op_select.spade:11,79" *)
    logic[1:0] _e_2163;
    localparam[1:0] _e_2167 = 2;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2165;
    (* src = "src/op_select.spade:11,117" *)
    logic[1:0] _e_2169;
    (* src = "src/op_select.spade:11,136" *)
    logic[1:0] _e_2171;
    (* src = "src/op_select.spade:11,96" *)
    logic[1:0] _e_2164;
    (* src = "src/op_select.spade:11,58" *)
    logic[1:0] _e_2158;
    (* src = "src/op_select.spade:11,21" *)
    logic[1:0] \mode ;
    (* src = "src/op_select.spade:15,6" *)
    logic[7:0] _e_2174;
    (* src = "src/op_select.spade:15,18" *)
    logic[7:0] _e_2176;
    (* src = "src/op_select.spade:15,30" *)
    logic[7:0] _e_2178;
    (* src = "src/op_select.spade:15,5" *)
    logic[25:0] _e_2173;
    assign _e_2137 = \rdr  >> _e_2139;
    assign \a  = _e_2137[7:0];
    assign _e_2142 = \rdr  >> _e_2144;
    assign \b  = _e_2142[7:0];
    assign \c  = \rdr [7:0];
    assign \cmd_bits  = \cmd [1:0];
    assign _e_2153 = \cmd_bits  == _e_2155;
    assign _e_2157 = {2'd3};
    assign _e_2159 = \cmd_bits  == _e_2161;
    assign _e_2163 = {2'd0};
    assign _e_2165 = \cmd_bits  == _e_2167;
    assign _e_2169 = {2'd1};
    assign _e_2171 = {2'd2};
    assign _e_2164 = _e_2165 ? _e_2169 : _e_2171;
    assign _e_2158 = _e_2159 ? _e_2163 : _e_2164;
    assign \mode  = _e_2153 ? _e_2157 : _e_2158;
    (* src = "src/op_select.spade:15,6" *)
    
    \std::conv::impl#15::as_int[2099]  \as_int_0 (.self_i(\a ), .output__(_e_2174));
    (* src = "src/op_select.spade:15,18" *)
    
    \std::conv::impl#15::as_int[2099]  \as_int_1 (.self_i(\b ), .output__(_e_2176));
    (* src = "src/op_select.spade:15,30" *)
    
    \std::conv::impl#15::as_int[2099]  \as_int_2 (.self_i(\c ), .output__(_e_2178));
    assign _e_2173 = {_e_2174, _e_2176, _e_2178, \mode };
    assign output__ = _e_2173;
endmodule


module \pmac::dir_switch::dir_switch  (
        input out_mode_i,
        output[7:0] output__
    );
    `COCOTB_CODE( pmac::dir_switch::dir_switch )
    logic \out_mode ;
    assign \out_mode  = out_mode_i;
    localparam[7:0] _e_2185 = 255;
    localparam[7:0] _e_2187 = 0;
    (* src = "src/dir_switch.spade:2,5" *)
    logic[7:0] _e_2182;
    assign _e_2182 = \out_mode  ? _e_2185 : _e_2187;
    assign output__ = _e_2182;
endmodule


module tt_um_pmac (
        input clk,
        input rst_n,
        input ena,
        input[7:0] ui_in,
        output[7:0] uo_out,
        input[7:0] uio_in,
        output[7:0] uio_out,
        output[7:0] uio_oe
    );
    `COCOTB_CODE( tt_um_pmac )
    logic[7:0] \uo_out_mut ;
    assign uo_out = \uo_out_mut ;
    logic[7:0] \uio_out_mut ;
    assign uio_out = \uio_out_mut ;
    logic[7:0] \uio_oe_mut ;
    assign uio_oe = \uio_oe_mut ;
    (* src = "src/main.spade:26,9" *)
    logic[7:0] _e_2189;
    (* src = "src/main.spade:25,9" *)
    logic \sipo_en_n ;
    (* src = "src/main.spade:25,9" *)
    logic \mac_en_n ;
    (* src = "src/main.spade:25,9" *)
    logic \clr ;
    (* src = "src/main.spade:25,9" *)
    logic \tdr_load_n ;
    (* src = "src/main.spade:25,9" *)
    logic \out_mode ;
    (* src = "src/main.spade:25,9" *)
    logic[2:0] \byte_sel ;
    logic[15:0] _e_2202;
    localparam[15:0] _e_2204 = 8;
    (* src = "src/main.spade:30,26" *)
    logic[15:0] _e_2201;
    logic[15:0] _e_2205;
    logic[15:0] \lhs ;
    logic[15:0] \rhs ;
    (* src = "<compiler dir>/core/ops.spade:419,34" *)
    logic[15:0] _e_3883;
    logic[15:0] \pins ;
    (* src = "src/main.spade:31,23" *)
    logic[3:0] \n0 ;
    localparam[15:0] _e_2214 = 4;
    (* src = "src/main.spade:32,29" *)
    logic[15:0] _e_2212;
    (* src = "src/main.spade:32,23" *)
    logic[3:0] \n1 ;
    localparam[15:0] _e_2219 = 8;
    (* src = "src/main.spade:33,29" *)
    logic[15:0] _e_2217;
    (* src = "src/main.spade:33,23" *)
    logic[3:0] \n2 ;
    localparam[15:0] _e_2224 = 12;
    (* src = "src/main.spade:34,29" *)
    logic[15:0] _e_2222;
    (* src = "src/main.spade:34,23" *)
    logic[3:0] \n3 ;
    (* src = "src/main.spade:37,16" *)
    logic[23:0] \rdr0 ;
    (* src = "src/main.spade:38,16" *)
    logic[23:0] \rdr1 ;
    (* src = "src/main.spade:39,16" *)
    logic[23:0] \rdr2 ;
    (* src = "src/main.spade:40,16" *)
    logic[23:0] \rdr3 ;
    localparam[7:0] _e_2252 = 0;
    (* src = "src/main.spade:43,29" *)
    logic[25:0] _e_2250;
    (* src = "src/main.spade:43,9" *)
    logic[7:0] \a0 ;
    (* src = "src/main.spade:43,9" *)
    logic[7:0] \b0 ;
    (* src = "src/main.spade:43,9" *)
    logic[7:0] \c0 ;
    (* src = "src/main.spade:43,9" *)
    logic[1:0] \_m0 ;
    localparam[7:0] _e_2260 = 0;
    (* src = "src/main.spade:44,29" *)
    logic[25:0] _e_2258;
    (* src = "src/main.spade:44,9" *)
    logic[7:0] \a1 ;
    (* src = "src/main.spade:44,9" *)
    logic[7:0] \b1 ;
    (* src = "src/main.spade:44,9" *)
    logic[7:0] \c1 ;
    (* src = "src/main.spade:44,9" *)
    logic[1:0] \_m1 ;
    localparam[7:0] _e_2268 = 0;
    (* src = "src/main.spade:45,29" *)
    logic[25:0] _e_2266;
    (* src = "src/main.spade:45,9" *)
    logic[7:0] \a2 ;
    (* src = "src/main.spade:45,9" *)
    logic[7:0] \b2 ;
    (* src = "src/main.spade:45,9" *)
    logic[7:0] \c2 ;
    (* src = "src/main.spade:45,9" *)
    logic[1:0] \_m2 ;
    localparam[7:0] _e_2276 = 0;
    (* src = "src/main.spade:46,29" *)
    logic[25:0] _e_2274;
    (* src = "src/main.spade:46,9" *)
    logic[7:0] \a3 ;
    (* src = "src/main.spade:46,9" *)
    logic[7:0] \b3 ;
    (* src = "src/main.spade:46,9" *)
    logic[7:0] \c3 ;
    (* src = "src/main.spade:46,9" *)
    logic[1:0] \_m3 ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3894;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3893;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_2284;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3906;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3907;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3905;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic \mac_rst_n ;
    (* src = "src/main.spade:53,28" *)
    logic[23:0] _e_3267;
    (* src = "src/main.spade:53,28" *)
    logic[23:0] _e_3268_mut;
    (* src = "src/main.spade:53,28" *)
    logic[23:0] _e_2287;
    (* src = "src/main.spade:53,28" *)
    logic[23:0] _e_2287_mut;
    (* src = "src/main.spade:53,9" *)
    logic[23:0] \acc0 ;
    (* src = "src/main.spade:53,9" *)
    logic[23:0] \acc0_inv_mut ;
    (* src = "src/main.spade:54,28" *)
    logic[23:0] _e_3269;
    (* src = "src/main.spade:54,28" *)
    logic[23:0] _e_3270_mut;
    (* src = "src/main.spade:54,28" *)
    logic[23:0] _e_2291;
    (* src = "src/main.spade:54,28" *)
    logic[23:0] _e_2291_mut;
    (* src = "src/main.spade:54,9" *)
    logic[23:0] \acc1 ;
    (* src = "src/main.spade:54,9" *)
    logic[23:0] \acc1_inv_mut ;
    (* src = "src/main.spade:55,28" *)
    logic[23:0] _e_3276;
    (* src = "src/main.spade:55,28" *)
    logic[23:0] _e_3277_mut;
    (* src = "src/main.spade:55,28" *)
    logic[23:0] _e_2295;
    (* src = "src/main.spade:55,28" *)
    logic[23:0] _e_2295_mut;
    (* src = "src/main.spade:55,9" *)
    logic[23:0] \acc2 ;
    (* src = "src/main.spade:55,9" *)
    logic[23:0] \acc2_inv_mut ;
    (* src = "src/main.spade:56,28" *)
    logic[23:0] _e_3282;
    (* src = "src/main.spade:56,28" *)
    logic[23:0] _e_3283_mut;
    (* src = "src/main.spade:56,28" *)
    logic[23:0] _e_2299;
    (* src = "src/main.spade:56,28" *)
    logic[23:0] _e_2299_mut;
    (* src = "src/main.spade:56,9" *)
    logic[23:0] \acc3 ;
    (* src = "src/main.spade:56,9" *)
    logic[23:0] \acc3_inv_mut ;
    localparam[0:0] _e_2311 = 1;
    localparam[0:0] _e_2321 = 1;
    localparam[0:0] _e_2331 = 1;
    localparam[0:0] _e_2341 = 1;
    (* src = "src/main.spade:63,20" *)
    logic[15:0] _e_2343;
    (* src = "src/main.spade:63,9" *)
    logic[7:0] \lo ;
    (* src = "src/main.spade:63,9" *)
    logic[7:0] \hi ;
    (* src = "src/main.spade:67,18" *)
    logic[7:0] _e_2362;
    (* src = "src/main.spade:26,9" *)
    
    \pmac::controller::controller  \controller_0 (.ui_in_i(\ui_in ), .clk_i(\clk ), .rst_n_i(\rst_n ), .output__(_e_2189));
    assign \sipo_en_n  = _e_2189[7];
    assign \mac_en_n  = _e_2189[6];
    assign \clr  = _e_2189[5];
    assign \tdr_load_n  = _e_2189[4];
    assign \out_mode  = _e_2189[3];
    assign \byte_sel  = _e_2189[2:0];
    assign _e_2202 = {8'b0, \uio_in };
    assign _e_2201 = _e_2202 << _e_2204;
    assign _e_2205 = {8'b0, \ui_in };
    assign \lhs  = _e_2201;
    assign \rhs  = _e_2205;
    assign _e_3883 = \lhs  | \rhs ;
    assign \pins  = _e_3883;
    assign \n0  = \pins [3:0];
    assign _e_2212 = \pins  >> _e_2214;
    assign \n1  = _e_2212[3:0];
    assign _e_2217 = \pins  >> _e_2219;
    assign \n2  = _e_2217[3:0];
    assign _e_2222 = \pins  >> _e_2224;
    assign \n3  = _e_2222[3:0];
    (* src = "src/main.spade:37,16" *)
    
    \pmac::sipo::sipo  \sipo_0 (.clk_i(\clk ), .rst_n_i(\rst_n ), .en_n_i(\sipo_en_n ), .sdi_i(\n0 ), .output__(\rdr0 ));
    (* src = "src/main.spade:38,16" *)
    
    \pmac::sipo::sipo  \sipo_1 (.clk_i(\clk ), .rst_n_i(\rst_n ), .en_n_i(\sipo_en_n ), .sdi_i(\n1 ), .output__(\rdr1 ));
    (* src = "src/main.spade:39,16" *)
    
    \pmac::sipo::sipo  \sipo_2 (.clk_i(\clk ), .rst_n_i(\rst_n ), .en_n_i(\sipo_en_n ), .sdi_i(\n2 ), .output__(\rdr2 ));
    (* src = "src/main.spade:40,16" *)
    
    \pmac::sipo::sipo  \sipo_3 (.clk_i(\clk ), .rst_n_i(\rst_n ), .en_n_i(\sipo_en_n ), .sdi_i(\n3 ), .output__(\rdr3 ));
    (* src = "src/main.spade:43,29" *)
    
    \pmac::op_select::op_select  \op_select_0 (.rdr_i(\rdr0 ), .cmd_i(_e_2252), .output__(_e_2250));
    assign \a0  = _e_2250[25:18];
    assign \b0  = _e_2250[17:10];
    assign \c0  = _e_2250[9:2];
    assign \_m0  = _e_2250[1:0];
    (* src = "src/main.spade:44,29" *)
    
    \pmac::op_select::op_select  \op_select_1 (.rdr_i(\rdr1 ), .cmd_i(_e_2260), .output__(_e_2258));
    assign \a1  = _e_2258[25:18];
    assign \b1  = _e_2258[17:10];
    assign \c1  = _e_2258[9:2];
    assign \_m1  = _e_2258[1:0];
    (* src = "src/main.spade:45,29" *)
    
    \pmac::op_select::op_select  \op_select_2 (.rdr_i(\rdr2 ), .cmd_i(_e_2268), .output__(_e_2266));
    assign \a2  = _e_2266[25:18];
    assign \b2  = _e_2266[17:10];
    assign \c2  = _e_2266[9:2];
    assign \_m2  = _e_2266[1:0];
    (* src = "src/main.spade:46,29" *)
    
    \pmac::op_select::op_select  \op_select_3 (.rdr_i(\rdr3 ), .cmd_i(_e_2276), .output__(_e_2274));
    assign \a3  = _e_2274[25:18];
    assign \b3  = _e_2274[17:10];
    assign \c3  = _e_2274[9:2];
    assign \_m3  = _e_2274[1:0];
    assign _e_3894 = {\clr };
    assign _e_3893 = ~_e_3894;
    assign _e_2284 = _e_3893;
    assign _e_3906 = {\rst_n };
    assign _e_3907 = {_e_2284};
    assign _e_3905 = _e_3906 & _e_3907;
    assign \mac_rst_n  = _e_3905;
    
    assign _e_3267 = _e_3268_mut;
    assign _e_2287 = {_e_3267};
    assign {_e_3268_mut} = _e_2287_mut;
    assign \acc0  = _e_2287[23:0];
    assign _e_2287_mut[23:0] = \acc0_inv_mut ;
    
    assign _e_3269 = _e_3270_mut;
    assign _e_2291 = {_e_3269};
    assign {_e_3270_mut} = _e_2291_mut;
    assign \acc1  = _e_2291[23:0];
    assign _e_2291_mut[23:0] = \acc1_inv_mut ;
    
    assign _e_3276 = _e_3277_mut;
    assign _e_2295 = {_e_3276};
    assign {_e_3277_mut} = _e_2295_mut;
    assign \acc2  = _e_2295[23:0];
    assign _e_2295_mut[23:0] = \acc2_inv_mut ;
    
    assign _e_3282 = _e_3283_mut;
    assign _e_2299 = {_e_3282};
    assign {_e_3283_mut} = _e_2299_mut;
    assign \acc3  = _e_2299[23:0];
    assign _e_2299_mut[23:0] = \acc3_inv_mut ;
    (* src = "src/main.spade:57,18" *)
    
    \pmac::mac::mac  \mac_0 (.clk_i(\clk ), .rst_n_i(\mac_rst_n ), .en_n_i(\mac_en_n ), .bias_i(\c0 ), .di_a_i(\a0 ), .di_b_i(\b0 ), .out_o(\acc0_inv_mut ), .oe_i(_e_2311));
    (* src = "src/main.spade:58,18" *)
    
    \pmac::mac::mac  \mac_1 (.clk_i(\clk ), .rst_n_i(\mac_rst_n ), .en_n_i(\mac_en_n ), .bias_i(\c1 ), .di_a_i(\a1 ), .di_b_i(\b1 ), .out_o(\acc1_inv_mut ), .oe_i(_e_2321));
    (* src = "src/main.spade:59,18" *)
    
    \pmac::mac::mac  \mac_2 (.clk_i(\clk ), .rst_n_i(\mac_rst_n ), .en_n_i(\mac_en_n ), .bias_i(\c2 ), .di_a_i(\a2 ), .di_b_i(\b2 ), .out_o(\acc2_inv_mut ), .oe_i(_e_2331));
    (* src = "src/main.spade:60,18" *)
    
    \pmac::mac::mac  \mac_3 (.clk_i(\clk ), .rst_n_i(\mac_rst_n ), .en_n_i(\mac_en_n ), .bias_i(\c3 ), .di_a_i(\a3 ), .di_b_i(\b3 ), .out_o(\acc3_inv_mut ), .oe_i(_e_2341));
    (* src = "src/main.spade:63,20" *)
    
    \pmac::tdr_mux::tdr_mux  \tdr_mux_0 (.clk_i(\clk ), .rst_n_i(\rst_n ), .load_n_i(\tdr_load_n ), .r0_i(\acc0 ), .r1_i(\acc1 ), .r2_i(\acc2 ), .r3_i(\acc3 ), .byte_sel_i(\byte_sel ), .output__(_e_2343));
    assign \lo  = _e_2343[15:8];
    assign \hi  = _e_2343[7:0];
    assign \uo_out_mut  = \lo ;
    
    assign \uio_out_mut  = \hi ;
    
    (* src = "src/main.spade:67,18" *)
    
    \pmac::dir_switch::dir_switch  \dir_switch_0 (.out_mode_i(\out_mode ), .output__(_e_2362));
    assign \uio_oe_mut  = _e_2362;
    
    
endmodule


module \std::conv::impl#11::as_clock  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#11::as_clock )
    logic \self ;
    assign \self  = self_i;
    logic _e_830;
    assign _e_830 = \self ;
    assign output__ = _e_830;
endmodule


module \std::conv::impl#11::as_uint  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#11::as_uint )
    logic \self ;
    assign \self  = self_i;
    logic _e_834;
    assign _e_834 = \self ;
    assign output__ = _e_834;
endmodule


module \std::conv::impl#12::as_bool  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#12::as_bool )
    logic \self ;
    assign \self  = self_i;
    logic _e_845;
    assign _e_845 = \self ;
    assign output__ = _e_845;
endmodule


module \std::conv::impl#13::as_bool  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#13::as_bool )
    logic \self ;
    assign \self  = self_i;
    logic _e_853;
    assign _e_853 = \self ;
    assign output__ = _e_853;
endmodule


module \std::conv::impl#14::as_uint[2088]  (
        input[23:0] self_i,
        output[23:0] output__
    );
    `COCOTB_CODE( std::conv::impl#14::as_uint[2088] )
    logic[23:0] \self ;
    assign \self  = self_i;
    logic[23:0] _e_860;
    assign _e_860 = \self ;
    assign output__ = _e_860;
endmodule


module \std::conv::impl#15::as_int[2099]  (
        input[7:0] self_i,
        output[7:0] output__
    );
    `COCOTB_CODE( std::conv::impl#15::as_int[2099] )
    logic[7:0] \self ;
    assign \self  = self_i;
    logic[7:0] _e_871;
    assign _e_871 = \self ;
    assign output__ = _e_871;
endmodule


module \std::default::impl#18::default  (
        output output__
    );
    `COCOTB_CODE( std::default::impl#18::default )
    localparam[0:0] _e_929 = 0;
    assign output__ = _e_929;
endmodule


module \std::default::impl#19::default  (
        
    );
    `COCOTB_CODE( std::default::impl#19::default )
    
endmodule

`default_nettype none