public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardRuleData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.SensitiveDataScannerStandardRuleData.TypeValue

        public init(id: String, type: Datadog.SensitiveDataScannerStandardRuleData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SensitiveDataScannerStandardRuleData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regex_standard_rule": .regexStandardRule
            case "machine_learning_standard_rule": .machineLearningStandardRule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regexStandardRule: "regex_standard_rule"
        case .machineLearningStandardRule: "machine_learning_standard_rule"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerStandardRuleData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regexStandardRule
        case machineLearningStandardRule
        case other(String)
    }
}
