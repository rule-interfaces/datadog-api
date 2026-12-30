public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnection: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgConnectionAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgConnection.TypeValue
        public var relationships: Datadog.OrgConnectionRelationships?

        public init(attributes: Datadog.OrgConnectionAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgConnectionRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgConnection
        }

        private init(
            attributes: Datadog.OrgConnectionAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.OrgConnection.TypeValue,
            relationships: Datadog.OrgConnectionRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.OrgConnection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgConnection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgConnection = "org_connection"
    }
}
