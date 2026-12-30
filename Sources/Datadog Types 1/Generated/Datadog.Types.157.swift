public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleTags: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.ApplicationSecurityWafCustomRuleTags.Category
        public var type: String
        @Rest
        public var additional: [String: String]

        public init(category: Datadog.ApplicationSecurityWafCustomRuleTags.Category, type: String, additional: [String: String] = [:]) {
            self.category = category
            self.type = type
            self.additional = additional
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleTags.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attack_attempt": .attackAttempt
            case "business_logic": .businessLogic
            case "security_response": .securityResponse
            case "api_security": .apiSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attackAttempt: "attack_attempt"
        case .businessLogic: "business_logic"
        case .securityResponse: "security_response"
        case .apiSecurity: "api_security"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleTags {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attackAttempt
        case businessLogic
        case securityResponse
        case apiSecurity
        case other(String)
    }
}
