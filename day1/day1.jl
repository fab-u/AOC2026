input = parse.(Int, readlines("day1/input.txt"))

counts = Dict()
for element in input
    if !(element in keys(counts))
        counts[element] = 0
    end
    counts[element] += 1
end

sorted_pairs = sort(collect(counts), by=last, rev=true)
println("Highest: ", prod(x -> x[1], sorted_pairs[1:3]))
println("Lowest:  ", prod(x -> x[1], sorted_pairs[end-2:end]))