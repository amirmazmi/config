

# May run out of memory


keyspace = raw"!#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~"
chars = 4
perms = Iterators.product(fill(keyspace, chars)...) |> collect |> vec

perms |> size |> println
# perms[1000:10005] |> println

