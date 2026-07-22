create_clock -period 41.667 -name sys_clk [get_ports clk]
set_property -dict {PACKAGE_PIN D13 IOSTANDARD LVCMOS33} [get_ports clk]



set_property -dict {PACKAGE_PIN D5  IOSTANDARD LVCMOS33} [get_ports led_pending[0]]
set_property -dict {PACKAGE_PIN A3  IOSTANDARD LVCMOS33} [get_ports led_pending[1]]
set_property -dict {PACKAGE_PIN B4  IOSTANDARD LVCMOS33} [get_ports led_pending[2]]
set_property -dict {PACKAGE_PIN A4  IOSTANDARD LVCMOS33} [get_ports led_pending[3]]
set_property -dict {PACKAGE_PIN E6  IOSTANDARD LVCMOS33} [get_ports led_pending[4]]
set_property -dict {PACKAGE_PIN C13  IOSTANDARD LVCMOS33} [get_ports led_pending[5]]
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS33} [get_ports led_pending[6]]
set_property -dict {PACKAGE_PIN D14 IOSTANDARD LVCMOS33} [get_ports led_pending[7]]



set_property -dict {PACKAGE_PIN A13  IOSTANDARD LVCMOS33} [get_ports sw[0]]
set_property -dict {PACKAGE_PIN F5  IOSTANDARD LVCMOS33} [get_ports sw[1]]
set_property -dict {PACKAGE_PIN E3  IOSTANDARD LVCMOS33} [get_ports sw[2]]
set_property -dict {PACKAGE_PIN F2  IOSTANDARD LVCMOS33} [get_ports sw[3]]
set_property -dict {PACKAGE_PIN A12  IOSTANDARD LVCMOS33} [get_ports sw[4]]
set_property -dict {PACKAGE_PIN D6  IOSTANDARD LVCMOS33} [get_ports sw[5]]
set_property -dict {PACKAGE_PIN D3  IOSTANDARD LVCMOS33} [get_ports sw[6]]
set_property -dict {PACKAGE_PIN F3  IOSTANDARD LVCMOS33} [get_ports sw[7]]



set_property -dict { PACKAGE_PIN J15  IOSTANDARD LVCMOS33 } [get_ports { seg_din }];  #7SEG_DIN
set_property -dict { PACKAGE_PIN J16  IOSTANDARD LVCMOS33 } [get_ports { seg_load }]; #7SEG_LOAD
set_property -dict { PACKAGE_PIN H12  IOSTANDARD LVCMOS33 } [get_ports { seg_clk }];  #7SEG_CLK


set_property -dict { PACKAGE_PIN T3   IOSTANDARD LVCMOS33 } [get_ports { led_reached }]; #PMOD IO_0
set_property -dict { PACKAGE_PIN R3   IOSTANDARD LVCMOS33 } [get_ports { led_blink }];   #PMOD IO_1


set_property -dict { PACKAGE_PIN E5   IOSTANDARD LVCMOS33 } [get_ports { rst }]; #PMOD IO_8


### ---- Emergency call button (pick a free PMOD or button pin) ----
#set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports emergency_btn]

### ---- UART TX to GSM module's RX pin ----
#set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports gsm_uart_tx]





## ---- Fire alarm button (pick a free pin) ----
set_property -dict {PACKAGE_PIN B5 IOSTANDARD LVCMOS33} [get_ports fire_btn_raw]

## ---- Emergency button (pick a free pin) ----
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports emergency_btn_raw]

## ---- Fire indicator LED (optional) ----
set_property -dict {PACKAGE_PIN N1 IOSTANDARD LVCMOS33} [get_ports led_fire]

## ---- Emergency indicator LED (optional) ----
set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33} [get_ports led_emergency]

## ---- UART TX to PC (same pin you already used for gsm_uart_tx before) ----
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports uart_tx]


set_property -dict {PACKAGE_PIN T4 IOSTANDARD LVCMOS33} [get_ports gsm_uart_tx]


set_property -dict {PACKAGE_PIN M2 IOSTANDARD LVCMOS33} [get_ports esp_to_fpga_rx]