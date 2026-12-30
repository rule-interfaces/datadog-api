public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DegradationData.TypeValue
        public var attributes: Datadog.DegradationDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.DegradationDataRelationships?

        public init(attributes: Datadog.DegradationDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, relationships: Datadog.DegradationDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .degradations
        }

        private init(
            type: Datadog.DegradationData.TypeValue,
            attributes: Datadog.DegradationDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.DegradationDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.DegradationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradations
    }
}
