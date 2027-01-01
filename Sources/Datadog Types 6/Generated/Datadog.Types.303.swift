import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToOutcomeData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RelationshipToOutcomeData.TypeValue.rule)
        public let type: Datadog.RelationshipToOutcomeData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .rule
        }

        private init(type: Datadog.RelationshipToOutcomeData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RelationshipToOutcomeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToOutcomeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
