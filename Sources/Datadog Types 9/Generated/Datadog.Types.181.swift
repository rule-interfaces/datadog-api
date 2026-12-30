public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleAction: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.ApplicationSecurityWafCustomRuleAction.Action
        public var parameters: Datadog.ApplicationSecurityWafCustomRuleActionParameters?

        public init(action: Datadog.ApplicationSecurityWafCustomRuleAction.Action, parameters: Datadog.ApplicationSecurityWafCustomRuleActionParameters? = nil) {
            self.action = action
            self.parameters = parameters
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleAction.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect_request": .redirectRequest
            case "block_request": .blockRequest
            case "block_by_auth": .blockByAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirectRequest: "redirect_request"
        case .blockRequest: "block_request"
        case .blockByAuth: "block_by_auth"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleAction {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirectRequest
        case blockRequest
        case blockByAuth
        case other(String)
    }
}
