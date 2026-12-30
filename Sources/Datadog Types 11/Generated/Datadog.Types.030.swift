public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatCreateOrganizationHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GoogleChatCreateOrganizationHandleRequestAttributes

        public init(attributes: Datadog.GoogleChatCreateOrganizationHandleRequestAttributes) {
            self.attributes = attributes
        }
    }
}
