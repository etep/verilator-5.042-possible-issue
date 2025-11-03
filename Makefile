VTARGET := --cc
V_FLAGS += --coverage

TOP := top.sv

all:
	verilator $(VTARGET) $(V_FLAGS) $(TOP)

clean:
	rm -rf obj_dir