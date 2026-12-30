public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var filter: Datadog.SpansFilterCreate
        public var filterType: Datadog.RetentionFilterUpdateAttributes.FilterType
        public var name: String
        public var rate: Double
        public var traceRate: Double?

        public init(enabled: Bool, filter: Datadog.SpansFilterCreate, filterType: Datadog.RetentionFilterUpdateAttributes.FilterType, name: String, rate: Double, traceRate: Double? = nil) {
            self.enabled = enabled
            self.filter = filter
            self.filterType = filterType
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
        }
    }
}

extension Datadog.RetentionFilterUpdateAttributes.FilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "spans-sampling-processor": .spansSamplingProcessor
            case "spans-errors-sampling-processor": .spansErrorsSamplingProcessor
            case "spans-appsec-sampling-processor": .spansAppsecSamplingProcessor
            case "spans-aiguard-sampling-processor": .spansAiguardSamplingProcessor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spansSamplingProcessor: "spans-sampling-processor"
        case .spansErrorsSamplingProcessor: "spans-errors-sampling-processor"
        case .spansAppsecSamplingProcessor: "spans-appsec-sampling-processor"
        case .spansAiguardSamplingProcessor: "spans-aiguard-sampling-processor"
        case .other(let value): value
        }
    }
}

extension Datadog.RetentionFilterUpdateAttributes {
    public enum FilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spansSamplingProcessor
        case spansErrorsSamplingProcessor
        case spansAppsecSamplingProcessor
        case spansAiguardSamplingProcessor
        case other(String)
    }
}
