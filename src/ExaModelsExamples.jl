module ExaModelsExamples

import NLPModels
import ExaModels
import COPSBenchmark
import ExaModelsPower
import LuksanVlcekBenchmark
include("OptimalControl/OptimalControl.jl")

const NAMES = Dict{Symbol, Vector{Symbol}}()

for MODULE in [:COPSBenchmark, :ExaModelsPower, :LuksanVlcekBenchmark, :ExaModelsOptimalControl]
    _NAMES = Symbol[]
    for name in names(eval(MODULE); all = true)
        str = string(name)
        if endswith(str, "model") && !startswith(str, "#")
            push!(_NAMES, name)
            @eval begin
                using .$MODULE: $name
                export $name
            end
        end
    end
    NAMES[MODULE] = _NAMES
end

end # module ExaModelsExamples
