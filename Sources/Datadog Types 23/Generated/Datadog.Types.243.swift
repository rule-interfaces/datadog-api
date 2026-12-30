public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SensitiveDataScannerGetConfigIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case sensitiveDataScannerRuleIncludedItem(Datadog.SensitiveDataScannerRuleIncludedItem)
        indirect case sensitiveDataScannerGroupIncludedItem(Datadog.SensitiveDataScannerGroupIncludedItem)
        case other(JSON)
    }
}

extension Datadog.SensitiveDataScannerGetConfigIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sensitive_data_scanner_rule") {
                    return .sensitiveDataScannerRuleIncludedItem(try Datadog.SensitiveDataScannerRuleIncludedItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sensitive_data_scanner_group") {
                    return .sensitiveDataScannerGroupIncludedItem(try Datadog.SensitiveDataScannerGroupIncludedItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sensitiveDataScannerRuleIncludedItem(let value): try Datadog.SensitiveDataScannerRuleIncludedItem.coder.json(value)
                case .sensitiveDataScannerGroupIncludedItem(let value): try Datadog.SensitiveDataScannerGroupIncludedItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
