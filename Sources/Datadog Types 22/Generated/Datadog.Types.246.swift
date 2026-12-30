public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentGroup: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatusPagesComponentGroup.TypeValue
        public var attributes: Datadog.StatusPagesComponentGroupAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.StatusPagesComponentGroupRelationships?

        public init(
            attributes: Datadog.StatusPagesComponentGroupAttributes? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            relationships: Datadog.StatusPagesComponentGroupRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .components
        }

        private init(
            type: Datadog.StatusPagesComponentGroup.TypeValue,
            attributes: Datadog.StatusPagesComponentGroupAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.StatusPagesComponentGroupRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.StatusPagesComponentGroup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPagesComponentGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case components
    }
}
