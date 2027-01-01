public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String

        public init(formula: String) {
            self.formula = formula
        }
    }
}
