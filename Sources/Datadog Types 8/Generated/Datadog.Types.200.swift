public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParamsElementRelativePosition: Hashable, Sendable, JSON.Coded {
        public var x: Double?
        public var y: Double?

        public init(x: Double? = nil, y: Double? = nil) {
            self.x = x
            self.y = y
        }
    }
}
