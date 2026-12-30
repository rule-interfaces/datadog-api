public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageLinkRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OnCallPageLinkRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .links
        }

        private init(id: String, type: Datadog.OnCallPageLinkRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OnCallPageLinkRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPageLinkRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case links
    }
}
