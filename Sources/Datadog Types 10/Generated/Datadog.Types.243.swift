public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventCustomAttributes: Hashable, Sendable, JSON.Coded {
        public var changedResource: Datadog.ChangeEventCustomAttributesChangedResource
        public var author: Datadog.ChangeEventCustomAttributesAuthor?
        public var changeMetadata: JSON?
        public var impactedResources: [Datadog.ChangeEventCustomAttributesImpactedResourcesItems]?
        public var newValue: JSON?
        public var prevValue: JSON?

        public init(
            changedResource: Datadog.ChangeEventCustomAttributesChangedResource,
            author: Datadog.ChangeEventCustomAttributesAuthor? = nil,
            changeMetadata: JSON? = nil,
            impactedResources: [Datadog.ChangeEventCustomAttributesImpactedResourcesItems]? = nil,
            newValue: JSON? = nil,
            prevValue: JSON? = nil
        ) {
            self.changedResource = changedResource
            self.author = author
            self.changeMetadata = changeMetadata
            self.impactedResources = impactedResources
            self.newValue = newValue
            self.prevValue = prevValue
        }
    }
}
