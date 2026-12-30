import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsage: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.HourlyUsage.TypeValue.usageTimeseries)
        public let type: Datadog.HourlyUsage.TypeValue
        public var attributes: Datadog.HourlyUsageAttributes?
        public var id: String?

        public init(attributes: Datadog.HourlyUsageAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .usageTimeseries
        }

        private init(type: Datadog.HourlyUsage.TypeValue, attributes: Datadog.HourlyUsageAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.HourlyUsage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HourlyUsage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usageTimeseries = "usage_timeseries"
    }
}
