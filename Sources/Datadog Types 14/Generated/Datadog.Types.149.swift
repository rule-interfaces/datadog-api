public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterAllAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64?
        public var createdBy: String?
        public var editable: Bool?
        public var enabled: Bool?
        public var executionOrder: Int64?
        public var filter: Datadog.SpansFilter?
        public var filterType: Datadog.RetentionFilterAllAttributes.FilterType?
        public var modifiedAt: Int64?
        public var modifiedBy: String?
        public var name: String?
        public var rate: Double?
        public var traceRate: Double?

        public init(
            createdAt: Int64? = nil,
            createdBy: String? = nil,
            editable: Bool? = nil,
            enabled: Bool? = nil,
            executionOrder: Int64? = nil,
            filter: Datadog.SpansFilter? = nil,
            filterType: Datadog.RetentionFilterAllAttributes.FilterType? = nil,
            modifiedAt: Int64? = nil,
            modifiedBy: String? = nil,
            name: String? = nil,
            rate: Double? = nil,
            traceRate: Double? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.editable = editable
            self.enabled = enabled
            self.executionOrder = executionOrder
            self.filter = filter
            self.filterType = filterType
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
        }
    }
}

extension Datadog.RetentionFilterAllAttributes.FilterType {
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

extension Datadog.RetentionFilterAllAttributes {
    public enum FilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spansSamplingProcessor
        case spansErrorsSamplingProcessor
        case spansAppsecSamplingProcessor
        case spansAiguardSamplingProcessor
        case other(String)
    }
}
