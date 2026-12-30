public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleCaseAction: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.SecurityMonitoringRuleCaseActionOptions?
        public var type: Datadog.SecurityMonitoringRuleCaseAction.TypeValue?

        public init(options: Datadog.SecurityMonitoringRuleCaseActionOptions? = nil, type: Datadog.SecurityMonitoringRuleCaseAction.TypeValue? = nil) {
            self.options = options
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleCaseAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block_ip": .blockIp
            case "block_user": .blockUser
            case "user_behavior": .userBehavior
            case "flag_ip": .flagIp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockIp: "block_ip"
        case .blockUser: "block_user"
        case .userBehavior: "user_behavior"
        case .flagIp: "flag_ip"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleCaseAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockIp
        case blockUser
        case userBehavior
        case flagIp
        case other(String)
    }
}
