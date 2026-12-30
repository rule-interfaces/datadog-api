public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatUpdateOrganizationHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GoogleChatUpdateOrganizationHandleRequestAttributes

        public init(attributes: Datadog.GoogleChatUpdateOrganizationHandleRequestAttributes) {
            self.attributes = attributes
        }
    }
}
