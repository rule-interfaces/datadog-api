public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParamsVariable: Hashable, Sendable, JSON.Coded {
        public var example: String
        public var name: String

        public init(example: String, name: String) {
            self.example = example
            self.name = name
        }
    }
}
