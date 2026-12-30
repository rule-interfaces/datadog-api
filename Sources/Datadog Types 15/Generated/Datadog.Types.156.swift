public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var granularity: Datadog.TelemetryQuotaAttributes.Granularity
        public var limit: Int64
        public var name: String
        public var notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold]
        public var origin: Datadog.TelemetryQuotaAttributes.Origin
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var droppingThreshold: Int32?
        public var samplingRate: Int32?
        public var samplingThreshold: Int32?
        public var status: Datadog.TelemetryQuotaAttributes.Status?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            granularity: Datadog.TelemetryQuotaAttributes.Granularity,
            limit: Int64,
            name: String,
            notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold],
            origin: Datadog.TelemetryQuotaAttributes.Origin,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            droppingThreshold: Int32? = nil,
            samplingRate: Int32? = nil,
            samplingThreshold: Int32? = nil,
            status: Datadog.TelemetryQuotaAttributes.Status? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.granularity = granularity
            self.limit = limit
            self.name = name
            self.notificationThresholds = notificationThresholds
            self.origin = origin
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.droppingThreshold = droppingThreshold
            self.samplingRate = samplingRate
            self.samplingThreshold = samplingThreshold
            self.status = status
        }
    }
}

extension Datadog.TelemetryQuotaAttributes.Granularity {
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

extension Datadog.TelemetryQuotaAttributes.Origin {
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

extension Datadog.TelemetryQuotaAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "notified": .notified
            case "quota_met": .quotaMet
            case "sampling": .sampling
            case "dropping": .dropping
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .notified: "notified"
        case .quotaMet: "quota_met"
        case .sampling: "sampling"
        case .dropping: "dropping"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Datadog.TelemetryQuotaAttributes {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case other(String)
    }
}

extension Datadog.TelemetryQuotaAttributes {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case metrics
        case other(String)
    }
}

extension Datadog.TelemetryQuotaAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case notified
        case quotaMet
        case sampling
        case dropping
        case disabled
        case other(String)
    }
}
