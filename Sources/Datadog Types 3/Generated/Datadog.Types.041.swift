public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatUpdateOrganizationHandleRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var spaceResourceName: String?

        public init(name: String? = nil, spaceResourceName: String? = nil) {
            self.name = name
            self.spaceResourceName = spaceResourceName
        }
    }
}
