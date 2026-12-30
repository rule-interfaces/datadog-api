import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesResponseDataItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.OutcomesResponseDataItem.TypeValue.outcome)
        public let type: Datadog.OutcomesResponseDataItem.TypeValue
        public var attributes: Datadog.OutcomesBatchResponseAttributes?
        public var id: String?
        public var relationships: Datadog.RuleOutcomeRelationships?

        public init(attributes: Datadog.OutcomesBatchResponseAttributes? = nil, id: String? = nil, relationships: Datadog.RuleOutcomeRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .outcome
        }

        private init(type: Datadog.OutcomesResponseDataItem.TypeValue, attributes: Datadog.OutcomesBatchResponseAttributes?, id: String?, relationships: Datadog.RuleOutcomeRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.OutcomesResponseDataItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OutcomesResponseDataItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outcome
    }
}
