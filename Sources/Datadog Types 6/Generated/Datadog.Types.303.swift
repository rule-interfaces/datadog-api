import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToRuleDataObject: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RelationshipToRuleDataObject.TypeValue.scorecard)
        public let type: Datadog.RelationshipToRuleDataObject.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .scorecard
        }

        private init(type: Datadog.RelationshipToRuleDataObject.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RelationshipToRuleDataObject.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToRuleDataObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scorecard
    }
}
