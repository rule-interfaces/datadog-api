public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppsResponseDataItems: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ListAppsResponseDataItemsAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ListAppsResponseDataItems.TypeValue
        public var meta: Datadog.AppMeta?
        public var relationships: Datadog.ListAppsResponseDataItemsRelationships?

        public init(
            attributes: Datadog.ListAppsResponseDataItemsAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            meta: Datadog.AppMeta? = nil,
            relationships: Datadog.ListAppsResponseDataItemsRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.relationships = relationships
            self.type = .appDefinitions
        }

        private init(
            attributes: Datadog.ListAppsResponseDataItemsAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ListAppsResponseDataItems.TypeValue,
            meta: Datadog.AppMeta?,
            relationships: Datadog.ListAppsResponseDataItemsRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.meta = meta
            self.relationships = relationships
        }
    }
}

extension Datadog.ListAppsResponseDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListAppsResponseDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appDefinitions
    }
}
