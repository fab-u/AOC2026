input = parse.(Int, readlines("day1/input.txt"))

counts = Dict()
for element in input
    if !(element in keys(counts))
        counts[element] = 0
    end
    counts[element] += 1
end

top_three = sort(collect(counts), by=last, rev=true)[1:3]
println(prod(x -> x[1], top_three))

bottom_three = sort(collect(counts), by=last, rev=false)[1:3]
println(prod(x -> x[1], bottom_three))