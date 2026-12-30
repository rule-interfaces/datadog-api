public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatAppNamedSpaceResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var organizationBindingId: String?
        public var resourceName: String?
        public var spaceUri: String?

        public init(displayName: String? = nil, organizationBindingId: String? = nil, resourceName: String? = nil, spaceUri: String? = nil) {
            self.displayName = displayName
            self.organizationBindingId = organizationBindingId
            self.resourceName = resourceName
            self.spaceUri = spaceUri
        }
    }
}
