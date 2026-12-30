import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleCaseActionOptions: Hashable, Sendable, JSON.Coded {
        public var duration: Int64?
        @Named("flaggedIPType")
        public var flaggedIpType: Datadog.SecurityMonitoringRuleCaseActionOptions.FlaggedIPType?
        @Named("userBehaviorName")
        public var userBehaviorName: String?
        @Rest
        public var additional: [String: JSON]

        public init(duration: Int64? = nil, flaggedIpType: Datadog.SecurityMonitoringRuleCaseActionOptions.FlaggedIPType? = nil, userBehaviorName: String? = nil, additional: [String: JSON] = [:]) {
            self.duration = duration
            self.flaggedIpType = flaggedIpType
            self.userBehaviorName = userBehaviorName
            self.additional = additional
        }
    }
}

extension Datadog.SecurityMonitoringRuleCaseActionOptions.FlaggedIPType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUSPICIOUS": .suspicious
            case "FLAGGED": .flagged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suspicious: "SUSPICIOUS"
        case .flagged: "FLAGGED"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleCaseActionOptions {
    public enum FlaggedIPType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suspicious
        case flagged
        case other(String)
    }
}
