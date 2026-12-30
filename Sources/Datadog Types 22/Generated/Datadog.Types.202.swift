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
    public struct StatusPagesComponentData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatusPagesComponentData.TypeValue
        public var attributes: Datadog.StatusPagesComponentDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.StatusPagesComponentDataRelationships?

        public init(
            attributes: Datadog.StatusPagesComponentDataAttributes? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            relationships: Datadog.StatusPagesComponentDataRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .components
        }

        private init(
            type: Datadog.StatusPagesComponentData.TypeValue,
            attributes: Datadog.StatusPagesComponentDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.StatusPagesComponentDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.StatusPagesComponentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPagesComponentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case components
    }
}
