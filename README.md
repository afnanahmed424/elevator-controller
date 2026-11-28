# Elevator Controller

Digital Logic Design semester project. An 8-floor elevator controller written in Verilog.

Floor buttons set requests, the controller moves the cabin in one direction serving requests on the way, and reverses when no request is left ahead. The current floor is shown on a seven segment display, and the door output stays on for a few clock cycles at each stop.

## Files

- `elevator.v` - the controller (FSM with IDLE, MOVE and DOOR states)
- `tb_elevator.v` - testbench
- `block_diagram.png` - block diagram
- `fsm_diagram.png` - state diagram

![Block diagram](block_diagram.png)

![FSM diagram](fsm_diagram.png)

## Run

```
iverilog -o sim elevator.v tb_elevator.v
vvp sim
```

The original project code was lost, so this was rebuilt and documented for this portfolio.
