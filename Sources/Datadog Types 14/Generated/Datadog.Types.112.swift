import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleThirdPartyOptions: Hashable, Sendable, JSON.Coded {
        @Named("defaultNotifications")
        public var defaultNotifications: [String]?
        @Named("defaultStatus")
        public var defaultStatus: Datadog.SecurityMonitoringRuleThirdPartyOptions.DefaultStatus?
        @Named("rootQueries")
        public var rootQueries: [Datadog.SecurityMonitoringThirdPartyRootQuery]?
        @Named("signalTitleTemplate")
        public var signalTitleTemplate: String?

        public init(
            defaultNotifications: [String]? = nil,
            defaultStatus: Datadog.SecurityMonitoringRuleThirdPartyOptions.DefaultStatus? = nil,
            rootQueries: [Datadog.SecurityMonitoringThirdPartyRootQuery]? = nil,
            signalTitleTemplate: String? = nil
        ) {
            self.defaultNotifications = defaultNotifications
            self.defaultStatus = defaultStatus
            self.rootQueries = rootQueries
            self.signalTitleTemplate = signalTitleTemplate
        }
    }
}

extension Datadog.SecurityMonitoringRuleThirdPartyOptions.DefaultStatus {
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

extension Datadog.SecurityMonitoringRuleThirdPartyOptions {
    public enum DefaultStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
