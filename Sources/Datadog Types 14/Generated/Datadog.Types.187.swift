public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachPolicyAttributes: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.SecurityAgentOutreachPolicyAttributes.Mode
        public var allowedDomains: [String]?
        public var rules: [Datadog.SecurityAgentOutreachRule]?
        public var suggestedDomains: [String]?

        public init(mode: Datadog.SecurityAgentOutreachPolicyAttributes.Mode, allowedDomains: [String]? = nil, rules: [Datadog.SecurityAgentOutreachRule]? = nil, suggestedDomains: [String]? = nil) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.rules = rules
            self.suggestedDomains = suggestedDomains
        }
    }
}

extension Datadog.SecurityAgentOutreachPolicyAttributes.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "manual": .manual
            case "automated": .automated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .manual: "manual"
        case .automated: "automated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentOutreachPolicyAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case manual
        case automated
        case other(String)
    }
}
