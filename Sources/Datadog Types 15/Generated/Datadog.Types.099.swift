public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReference: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamReference.TypeValue
        public var attributes: Datadog.TeamReferenceAttributes?
        public var id: String?

        public init(attributes: Datadog.TeamReferenceAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .teams
        }

        private init(type: Datadog.TeamReference.TypeValue, attributes: Datadog.TeamReferenceAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TeamReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams
    }
}
