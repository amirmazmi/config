#-----------------------------------------------------------------------------------------
#
#   Logging example
#
#       Author  : Amir Azmi
#       Created : 27 Nov 2025
#       Updated : 27 Nov 2026
#
#
#-----------------------------------------------------------------------------------------
#
#
#   julia --project=api_stream_proj -t7,1
#
#   julia -t7,1 --project=api_stream_proj api_threads_save.jl
#
#
#-----------------------------------------------------------------------------------------

using DataFrames
using Logging
using LoggingExtras


#-----------------------------------------------------------------------------------------

#### Logging
log_level_dict = Dict( "error" => Logging.Error, "warn" => Logging.Warn,
                  "info" => Logging.Info, "debug" => Logging.Debug )
logdir = joinpath(@__DIR__, "logs")
!ispath(logdir) && mkpath(logdir)           # create if not exists
logfile_pattern = raw"yyyy-mm-dd_HH_\e\v\e\n\t\_\s\t\r\e\a\m\.\l\o\g"

function fmt_log(io::IOContext,  log_args::NamedTuple)
    # Write the formatted log message to logger.io
    # val_print =  length( values(values(log_args.kwargs)) ) > 0 ? values(values(log_args.kwargs)) : ""
    val_print =  length( values(log_args.kwargs)) > 0 ? values( values(log_args.kwargs)) : ""
    val_print2 =  isa( val_print, Tuple) ? val_print[1] : val_print
    println( io, Dates.now(), "\t [ ",
             rpad(log_args.level, 5), " ]  ",
             # "(", log_args._module, ")\t",
             log_args.message, "  ",
             isa( val_print2, DataFrame) ? "\n" : " ",
             val_print2,
             isa( val_print2, DataFrame) ? "\n" : ""
             )
end

logger = @pipe DatetimeRotatingFileLogger( fmt_log, logdir, logfile_pattern) |>
            ActiveFilteredLogger(_) do args
                # println(args.kwargs)
                return args.level >= log_level_dict[LOG_LEVEL] && !occursin("HTTP", string(args._module))
            end

global_logger(logger)


#-----------------------------------------------------------------------------------------
