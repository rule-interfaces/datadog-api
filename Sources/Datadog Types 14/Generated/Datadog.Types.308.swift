public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarMeta: Hashable, Sendable, JSON.Coded {
        public var unit: [Datadog.Unit?]?

        public init(unit: [Datadog.Unit?]? = nil) {
            self.unit = unit
        }
    }
}
