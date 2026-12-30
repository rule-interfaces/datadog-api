public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceAccountCreateAttributes
        public let type: Datadog.ServiceAccountCreateData.TypeValue
        public var relationships: Datadog.UserRelationships?

        public init(attributes: Datadog.ServiceAccountCreateAttributes, relationships: Datadog.UserRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .users
        }

        private init(attributes: Datadog.ServiceAccountCreateAttributes, type: Datadog.ServiceAccountCreateData.TypeValue, relationships: Datadog.UserRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.ServiceAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
