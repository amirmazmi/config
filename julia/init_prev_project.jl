#-------------------------------------------------------------------------------
#
#   Initialize a previous project
#
#       Author  : Amir Azmi
#       Created : 11 Dec 2025
#       Updated : 11 Dec 2025
#
#
#-----------------------------------------------------------------------------------------
# source: https://discourse.julialang.org/t/how-to-see-all-installed-packages-a-few-other-pkg-related-questions/1231

# example:        julia --project=APIconn_pkg -t7,1

#-----------------------------------------------------------------------------------------

using Dates
using Pkg

fname_header = "jl-project-dependencies-"
proj_dep_file() =  fname_header * Dates.format( now(), "yyyy-mm-dd_HH-MM") * ".txt"


function getInstalled()
    # make list of packages:
    deps = [pair.second for pair in Pkg.dependencies()]
    direct_deps = filter(p -> p.is_direct_dep, deps)
    [(x.name, x.version) for x in direct_deps]
    pkg_name_version = [(x.name, x.version) for x in direct_deps]
    pkg_list = [x.name for x in direct_deps]
    return pkg_name_version
end


# save list for later
function saveInstalled( pkg_list; outfile = proj_dep_file())
    open(outfile, "w") do f
        for i in pkg_list
            println(f, i[1] * " " * string(i[2]) )
        end
    end
end



# retrieve list and add packages
function installDependencies(fname = fname_header)
    targ_file = filter(line -> occursin(fname_header, line), readdir())
    (length( targ_file) == 1 ) && open( targ_file[1], "r") do file
        for line in eachline(file)
            pkg_details = split(line, " ")
            println( "\n", pkg_details)
            Pkg.add( pkg_details[1])
            Pkg.pin( name=pkg_details[1], version=string(pkg_details[2]))
            # Pkg.add(line)
        end
    end
end





# execute
#saveInstalled( getInstalled() )

# to install dependencies
# installDependencies()






#-----------------------------------------------------------------------------------------
#-----------------------------------------------------------------------------------------
#-----------------------------------------------------------------------------------------
#
# for i in pkg_list
#     println( i[1] * " " * string(i[2]) )
# end
#


