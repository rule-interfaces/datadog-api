public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var filter: Datadog.SpansFilterCreate
        public let filterType: Datadog.RetentionFilterCreateAttributes.FilterType
        public var name: String
        public var rate: Double
        public var traceRate: Double?

        public init(enabled: Bool, filter: Datadog.SpansFilterCreate, name: String, rate: Double, traceRate: Double? = nil) {
            self.enabled = enabled
            self.filter = filter
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
            self.filterType = .spansSamplingProcessor
        }

        private init(enabled: Bool, filter: Datadog.SpansFilterCreate, filterType: Datadog.RetentionFilterCreateAttributes.FilterType, name: String, rate: Double, traceRate: Double?) {
            self.enabled = enabled
            self.filter = filter
            self.filterType = filterType
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
        }
    }
}

extension Datadog.RetentionFilterCreateAttributes.FilterType {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterCreateAttributes {
    public enum FilterType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spansSamplingProcessor = "spans-sampling-processor"
    }
}
