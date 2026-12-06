TOP := adder_display
PART := xc7a35tcpg236-1
OPENXC7 ?= /opt/openxc7
CHIPDB ?= $(OPENXC7)/share/nextpnr/himbaechel/xilinx/chipdb-xc7a50t.bin
DB_ROOT ?= $(OPENXC7)/share/nextpnr/external/prjxray-db/artix7

SRC := $(wildcard src/*.v)
XDC := constraints/Basys3_adder_display.xdc
B := build

export PATH := $(PATH):$(OPENXC7)/bin

.PHONY: all sim flash clean
.DELETE_ON_ERROR:

all: $(B)/$(TOP).bit

$(B):
	mkdir -p $@

$(B)/$(TOP).json: $(SRC) | $(B)
	cd $(B) && yosys -q -l yosys.log -p "read_verilog $(abspath $(SRC)); synth_xilinx -flatten -abc9 -arch xc7 -top $(TOP); write_json $(@F)"

$(B)/$(TOP).fasm: $(B)/$(TOP).json $(XDC)
	nextpnr-xilinx --device $(PART) --chipdb $(CHIPDB) --json $< -o xdc=$(XDC) -o fasm=$@ -q -l $(B)/nextpnr.log

$(B)/$(TOP).frames: $(B)/$(TOP).fasm
	fasm2frames --part $(PART) --db-root $(DB_ROOT) $< $@

$(B)/$(TOP).bit: $(B)/$(TOP).frames
	xc7frames2bit --part_file $(DB_ROOT)/$(PART)/part.yaml --part_name $(PART) --frm_file $< --output_file $@

sim: | $(B)
	iverilog -o $(B)/tb_full_adder sim/tb_full_adder.v src/full_adder.v
	cd $(B) && vvp tb_full_adder
	iverilog -o $(B)/tb_adder8 sim/tb_adder8.v src/adder8.v src/full_adder.v
	cd $(B) && vvp tb_adder8

flash: $(B)/$(TOP).bit
	openFPGALoader -b basys3 $<

clean:
	rm -rf $(B)
