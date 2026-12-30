public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParamsElementUserLocatorValuesItems: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems.TypeValue?
        public var value: String?

        public init(type: Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems.TypeValue? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessibility-id": .accessibilityId
            case "id": .id
            case "ios-predicate-string": .iosPredicateString
            case "ios-class-chain": .iosClassChain
            case "xpath": .xpath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessibilityId: "accessibility-id"
        case .id: "id"
        case .iosPredicateString: "ios-predicate-string"
        case .iosClassChain: "ios-class-chain"
        case .xpath: "xpath"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileStepParamsElementUserLocatorValuesItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessibilityId
        case id
        case iosPredicateString
        case iosClassChain
        case xpath
        case other(String)
    }
}
