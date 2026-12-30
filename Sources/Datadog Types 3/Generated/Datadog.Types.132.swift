public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationHandleResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var spaceDisplayName: String?
        public var spaceResourceName: String?

        public init(name: String? = nil, spaceDisplayName: String? = nil, spaceResourceName: String? = nil) {
            self.name = name
            self.spaceDisplayName = spaceDisplayName
            self.spaceResourceName = spaceResourceName
        }
    }
}
