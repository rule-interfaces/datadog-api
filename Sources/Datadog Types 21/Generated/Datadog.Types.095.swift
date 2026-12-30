public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteFindingsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MuteFindingsRequestDataAttributes
        public var relationships: Datadog.MuteFindingsRequestDataRelationships
        public let type: Datadog.MuteFindingsRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.MuteFindingsRequestDataAttributes, relationships: Datadog.MuteFindingsRequestDataRelationships, id: String? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.id = id
            self.type = .mute
        }

        private init(attributes: Datadog.MuteFindingsRequestDataAttributes, relationships: Datadog.MuteFindingsRequestDataRelationships, type: Datadog.MuteFindingsRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.MuteFindingsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MuteFindingsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mute
    }
}
