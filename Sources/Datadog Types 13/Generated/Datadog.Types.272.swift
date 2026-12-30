public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationJourneyCompositeRule: Hashable, Sendable, JSON.Coded {
        public var kind: Datadog.RUMOperationJourneyCompositeRule.Kind
        public var predicates: [Datadog.RUMOperationJourneyPredicate]
        public var compositeRuleId: String?
        public var configVersion: String?
        public var maxWindowMs: Int64?

        public init(
            kind: Datadog.RUMOperationJourneyCompositeRule.Kind,
            predicates: [Datadog.RUMOperationJourneyPredicate],
            compositeRuleId: String? = nil,
            configVersion: String? = nil,
            maxWindowMs: Int64? = nil
        ) {
            self.kind = kind
            self.predicates = predicates
            self.compositeRuleId = compositeRuleId
            self.configVersion = configVersion
            self.maxWindowMs = maxWindowMs
        }
    }
}

extension Datadog.RUMOperationJourneyCompositeRule.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all_of": .allOf
            case "in_order": .inOrder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allOf: "all_of"
        case .inOrder: "in_order"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMOperationJourneyCompositeRule {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allOf
        case inOrder
        case other(String)
    }
}
