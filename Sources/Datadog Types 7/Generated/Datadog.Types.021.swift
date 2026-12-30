public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLevelObjectiveQuery: Hashable, Sendable, JSON.Coded {
        public var denominator: String
        public var numerator: String

        public init(denominator: String, numerator: String) {
            self.denominator = denominator
            self.numerator = numerator
        }
    }
}
