public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleConditionParameters: Hashable, Sendable, JSON.Coded {
        public var inputs: [Datadog.ApplicationSecurityWafCustomRuleConditionInput]
        public var data: String?
        public var list: [String]?
        public var options: Datadog.ApplicationSecurityWafCustomRuleConditionOptions?
        public var regex: String?
        public var type: Datadog.ApplicationSecurityWafCustomRuleConditionParameters.TypeValue?
        public var value: String?

        public init(
            inputs: [Datadog.ApplicationSecurityWafCustomRuleConditionInput],
            data: String? = nil,
            list: [String]? = nil,
            options: Datadog.ApplicationSecurityWafCustomRuleConditionOptions? = nil,
            regex: String? = nil,
            type: Datadog.ApplicationSecurityWafCustomRuleConditionParameters.TypeValue? = nil,
            value: String? = nil
        ) {
            self.inputs = inputs
            self.data = data
            self.list = list
            self.options = options
            self.regex = regex
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleConditionParameters.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "signed": .signed
            case "unsigned": .unsigned
            case "float": .float
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .signed: "signed"
        case .unsigned: "unsigned"
        case .float: "float"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleConditionParameters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case signed
        case unsigned
        case float
        case string
        case other(String)
    }
}
