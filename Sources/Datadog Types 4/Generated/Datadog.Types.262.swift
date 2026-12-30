public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsageMeasurement: Hashable, Sendable, JSON.Coded {
        public var usageType: String?
        public var value: Int64?

        public init(usageType: String? = nil, value: Int64? = nil) {
            self.usageType = usageType
            self.value = value
        }
    }
}
