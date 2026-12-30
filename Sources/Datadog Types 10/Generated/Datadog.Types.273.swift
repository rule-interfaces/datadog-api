public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct CommitmentsScalarColumnMeta: Hashable, Sendable, JSON.Coded {
        public var unit: Datadog.CommitmentsUnit?

        public init(unit: Datadog.CommitmentsUnit? = nil) {
            self.unit = unit
        }
    }
}
