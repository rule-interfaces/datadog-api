import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalStartRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var input: String
        @Named("inputType")
        public var inputType: Datadog.SecurityMonitoringRuleProposalStartRequestAttributes.InputType

        public init(input: String, inputType: Datadog.SecurityMonitoringRuleProposalStartRequestAttributes.InputType) {
            self.input = input
            self.inputType = inputType
        }
    }
}

extension Datadog.SecurityMonitoringRuleProposalStartRequestAttributes.InputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "natural_language": .naturalLanguage
            case "spl": .spl
            case "kql": .kql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .naturalLanguage: "natural_language"
        case .spl: "spl"
        case .kql: "kql"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleProposalStartRequestAttributes {
    public enum InputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalLanguage
        case spl
        case kql
        case other(String)
    }
}
