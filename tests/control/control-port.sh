# Sourced by the step control tests. Flow is started on port 0 so the server
# picks a free port itself; asking Python for a free port first and passing
# it on raced with other processes on busy runners.
#
# Copyright 2026 Dr Alan Tominey.

# Prints the port the control server of a flow run is listening on, read from
# the run's log. Fails if the run exits first or nothing appears in 120 s.
# Usage: port=$(control_port LOG PID)
control_port() {
    local log=$1 pid=$2 line
    for _ in $(seq 1200); do
        line=$(grep -m1 -o 'Control server listening on port [0-9]*' "$log" 2> /dev/null)
        if [ -n "$line" ]; then
            echo "${line##* }"
            return 0
        fi
        kill -0 "$pid" 2> /dev/null || return 1
        sleep 0.1
    done
    return 1
}
