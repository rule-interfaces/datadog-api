public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageAsIncluded: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatusPageAsIncluded.TypeValue
        public var attributes: Datadog.StatusPageAsIncludedAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.StatusPageAsIncludedRelationships?

        public init(attributes: Datadog.StatusPageAsIncludedAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, relationships: Datadog.StatusPageAsIncludedRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .statusPages
        }

        private init(
            type: Datadog.StatusPageAsIncluded.TypeValue,
            attributes: Datadog.StatusPageAsIncludedAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.StatusPageAsIncludedRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.StatusPageAsIncluded.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPageAsIncluded {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}
