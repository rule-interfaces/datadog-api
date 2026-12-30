public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventAttributes: Hashable, Sendable, JSON.Coded {
        public var changedResource: Datadog.ChangeEventAttributesChangedResource
        public var aggregationKey: String?
        public var author: Datadog.ChangeEventAttributesAuthor?
        public var changeMetadata: JSON?
        public var evt: Datadog.EventSystemAttributes?
        public var impactedResources: [Datadog.ChangeEventAttributesImpactedResourcesItem]?
        public var newValue: JSON?
        public var prevValue: JSON?
        public var service: String?
        public var timestamp: Int64?
        public var title: String?

        public init(
            changedResource: Datadog.ChangeEventAttributesChangedResource,
            aggregationKey: String? = nil,
            author: Datadog.ChangeEventAttributesAuthor? = nil,
            changeMetadata: JSON? = nil,
            evt: Datadog.EventSystemAttributes? = nil,
            impactedResources: [Datadog.ChangeEventAttributesImpactedResourcesItem]? = nil,
            newValue: JSON? = nil,
            prevValue: JSON? = nil,
            service: String? = nil,
            timestamp: Int64? = nil,
            title: String? = nil
        ) {
            self.changedResource = changedResource
            self.aggregationKey = aggregationKey
            self.author = author
            self.changeMetadata = changeMetadata
            self.evt = evt
            self.impactedResources = impactedResources
            self.newValue = newValue
            self.prevValue = prevValue
            self.service = service
            self.timestamp = timestamp
            self.title = title
        }
    }
}
