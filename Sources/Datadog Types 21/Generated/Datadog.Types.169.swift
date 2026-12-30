public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OnCallPageData.TypeValue
        public var attributes: Datadog.OnCallPageDataAttributes?
        public var relationships: Datadog.OnCallPageDataRelationships?

        @inline(never)
        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.OnCallPageDataAttributes? = nil, relationships: Datadog.OnCallPageDataRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .pages
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.OnCallPageData.TypeValue,
            attributes: Datadog.OnCallPageDataAttributes?,
            relationships: Datadog.OnCallPageDataRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.OnCallPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pages
    }
}
