public import Datadog_Types_1
public import Datadog_Types_14
public import JSON

extension Datadog {
    public enum SensitiveDataScannerTargetRuleAttributes: Hashable, Sendable, JSON.Coded {
        indirect case sensitiveDataScannerCustomRegexRuleAttributes(Datadog.SensitiveDataScannerCustomRegexRuleAttributes)
        indirect case sensitiveDataScannerStandardRegexRuleAttributes(Datadog.SensitiveDataScannerStandardRegexRuleAttributes)
        indirect case sensitiveDataScannerMachineLearningRuleAttributes(Datadog.SensitiveDataScannerMachineLearningRuleAttributes)
        case other(JSON)
    }
}

extension Datadog.SensitiveDataScannerTargetRuleAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["rule_type"] == .string("regex_custom_rule") {
                    return .sensitiveDataScannerCustomRegexRuleAttributes(try Datadog.SensitiveDataScannerCustomRegexRuleAttributes.coder.parse(json: json))
                }
                if json.isObject && json["rule_type"] == .string("regex_standard_rule") {
                    return .sensitiveDataScannerStandardRegexRuleAttributes(try Datadog.SensitiveDataScannerStandardRegexRuleAttributes.coder.parse(json: json))
                }
                if json.isObject && json["rule_type"] == .string("machine_learning_standard_rule") {
                    return .sensitiveDataScannerMachineLearningRuleAttributes(try Datadog.SensitiveDataScannerMachineLearningRuleAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sensitiveDataScannerCustomRegexRuleAttributes(let value): try Datadog.SensitiveDataScannerCustomRegexRuleAttributes.coder.json(value)
                case .sensitiveDataScannerStandardRegexRuleAttributes(let value): try Datadog.SensitiveDataScannerStandardRegexRuleAttributes.coder.json(value)
                case .sensitiveDataScannerMachineLearningRuleAttributes(let value): try Datadog.SensitiveDataScannerMachineLearningRuleAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
