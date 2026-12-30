public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatusPageData.TypeValue
        public var attributes: Datadog.StatusPageDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.StatusPageDataRelationships?

        public init(attributes: Datadog.StatusPageDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, relationships: Datadog.StatusPageDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .statusPages
        }

        private init(
            type: Datadog.StatusPageData.TypeValue,
            attributes: Datadog.StatusPageDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.StatusPageDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.StatusPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}
