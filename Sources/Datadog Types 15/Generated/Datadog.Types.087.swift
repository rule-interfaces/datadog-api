public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var granularity: Datadog.TelemetryQuotaCreateAttributes.Granularity
        public var limit: Int64
        public var name: String
        public var origin: Datadog.TelemetryQuotaCreateAttributes.Origin
        public var droppingThreshold: Int32?
        public var enabled: Bool?
        public var notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold]?
        public var samplingRate: Int32?
        public var samplingThreshold: Int32?

        public init(
            granularity: Datadog.TelemetryQuotaCreateAttributes.Granularity,
            limit: Int64,
            name: String,
            origin: Datadog.TelemetryQuotaCreateAttributes.Origin,
            droppingThreshold: Int32? = nil,
            enabled: Bool? = nil,
            notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold]? = nil,
            samplingRate: Int32? = nil,
            samplingThreshold: Int32? = nil
        ) {
            self.granularity = granularity
            self.limit = limit
            self.name = name
            self.origin = origin
            self.droppingThreshold = droppingThreshold
            self.enabled = enabled
            self.notificationThresholds = notificationThresholds
            self.samplingRate = samplingRate
            self.samplingThreshold = samplingThreshold
        }
    }
}

extension Datadog.TelemetryQuotaCreateAttributes.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Datadog.TelemetryQuotaCreateAttributes.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "spans": .spans
            case "metrics": .metrics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .spans: "spans"
        case .metrics: "metrics"
        case .other(let value): value
        }
    }
}

extension Datadog.TelemetryQuotaCreateAttributes {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case other(String)
    }
}

extension Datadog.TelemetryQuotaCreateAttributes {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case metrics
        case other(String)
    }
}
