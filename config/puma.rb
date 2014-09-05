#threads 4,16
#workers 1
#preload_app!

root = '/home/vidaica/personal/deployed_projects/facebooker'
# Set the working application directory, default is the current directory.
directory "#{root}/current"

# default is “development”
environment 'development'

# Daemonize the server into the background. Highly suggest that
# this be combined with “pidfile” and “stdout_redirect”.
#
# The default is “false”.
#
# daemonize
# daemonize false

# PID file location
pidfile "#{root}/shared/tmp/pids/puma.pid"

# Use “path” as the file to store the server info state. This is
# used by “pumactl” to query and control the server.
#
state_path "#{root}/shared/tmp/pids/puma.state"

# Redirect STDOUT and STDERR to files specified. The 3rd parameter
# (“append”) specifies whether the output is appended, the default is
# “false”.
#
stdout_redirect "#{root}/shared/log/puma.log", "#{root}/shared/log/puma.error.log", true

# Configure “min” to be the minimum number of threads to use to answer
# requests and “max” the maximum.
#
# The default is “0, 16”.
#
threads 4, 16

# Bind the server to “url”. “tcp://”, “unix://” and “ssl://” are the only
# accepted protocols.
#
# The default is “tcp://0.0.0.0:9292”.
#bind 'unix:///tmp/facebooker.sock' 
#bind 'unix:///var/run/facebooker.sock'

# How many worker processes to run.
#
# The default is “0”.
#
workers 1

# Time-out
worker_timeout 60