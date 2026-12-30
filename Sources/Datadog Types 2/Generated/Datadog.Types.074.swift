import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertJobResultsToSignalsAttributes: Hashable, Sendable, JSON.Coded {
        @Named("jobResultIds")
        public var jobResultIds: [String]
        public var notifications: [String]
        @Named("signalMessage")
        public var signalMessage: String
        @Named("signalSeverity")
        public var signalSeverity: Datadog.ConvertJobResultsToSignalsAttributes.SignalSeverity

        public init(jobResultIds: [String], notifications: [String], signalMessage: String, signalSeverity: Datadog.ConvertJobResultsToSignalsAttributes.SignalSeverity) {
            self.jobResultIds = jobResultIds
            self.notifications = notifications
            self.signalMessage = signalMessage
            self.signalSeverity = signalSeverity
        }
    }
}

extension Datadog.ConvertJobResultsToSignalsAttributes.SignalSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Datadog.ConvertJobResultsToSignalsAttributes {
    public enum SignalSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
