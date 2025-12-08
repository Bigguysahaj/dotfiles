# tmux based bashrc config functions
jpalletizer() {
  PROJECT_DIR="$HOME/github/jacobi-robotics/palletizer"
  
  # 2. Check for the secret key (Don't put the key in the file!)
  if [ -z "$JACOBI_LICENSE_KEY" ]; then
    echo "Error: JACOBI_LICENSE_KEY environment variable is not set."
    return 1
  fi

  if ! tmux has-session -t main 2>/dev/null; then
    tmux new-session -d -s main
    sleep 0.5
  fi

  tmux new-window -t main -n jacobi
  sleep 0.5
  
  # Pane 0: UI
  tmux send-keys -t main:jacobi.0 "cd $PROJECT_DIR/ui && source venv/bin/activate && clear && npm start" Enter
  sleep 0.5

  # Pane 1: Runner .py
  tmux split-window -t main:jacobi.0 -h
  sleep 0.5
  # Using the variable here
  tmux send-keys -t main:jacobi.1 "cd $PROJECT_DIR && source venv/bin/activate && clear && jacobi-get-license $JACOBI_LICENSE_KEY && python3 palletizer/runner.py" Enter
  sleep 0.5

  # Pane 2: Uvicorn
  tmux split-window -t main:jacobi.1 -v
  sleep 0.5
  tmux send-keys -t main:jacobi.2 "cd $PROJECT_DIR && source venv/bin/activate && clear && uvicorn server:app --app-dir palletizer --reload --port 8080" Enter
  sleep 0.5

  tmux select-window -t main:jacobi
  tmux select-pane -t main:jacobi.0

  if [ -z "$TMUX" ]; then
    tmux attach-session -t main
  else
    tmux switch-client -t main
  fi
}

jmixedcase() {
  if ! tmux has-session -t main 2>/dev/null; then
    tmux new-session -d -s main
    sleep 0.5 # Give tmux a moment to initialize the session
  fi

  tmux new-window -t main -n jacobi
  sleep 0.5

  # Pane 0: UI
  tmux send-keys -t main:jacobi.0 "cd /home/bigguysahaj/github/jacobi-robotics/mixed-case && source venv/bin/activate && export PYTHONPATH=./:${PYTHONPATH} && export JACOBI_SIMULATED=ON && export JACOBI_SIMULATED_DRIVER_TIME_SPEED=8.0 && cd ui && clear && npm start" Enter
  sleep 0.5

  # Pane 1: Application Runner .py
  tmux split-window -t main:jacobi.0 -h
  sleep 0.5
  tmux send-keys -t main:jacobi.1 "cd /home/bigguysahaj/github/jacobi-robotics/mixed-case && source venv/bin/activate && export PYTHONPATH=./:${PYTHONPATH} && export JACOBI_SIMULATED=ON && export JACOBI_SIMULATED_DRIVER_TIME_SPEED=8.0 &&clear && python application/runner.py" Enter
  sleep 0.5

  # Pane 2: Uvicorn
  tmux split-window -t main:jacobi.1 -v
  sleep 0.5
  tmux send-keys -t main:jacobi.2 "cd /home/bigguysahaj/github/jacobi-robotics/mixed-case && source venv/bin/activate && export PYTHONPATH=./:${PYTHONPATH} && export JACOBI_SIMULATED=ON && export JACOBI_SIMULATED_DRIVER_TIME_SPEED=8.0 && clear && uvicorn server:app --app-dir application --host 0.0.0.0 --port 8001" Enter
  sleep 0.5

  tmux select-window -t main:jacobi
  tmux select-pane -t main:jacobi.0

  if [ -z "$TMUX" ]; then
    tmux attach-session -t main
  else
    tmux switch-client -t main
  fi
}

