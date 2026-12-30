public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationHandleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatOrganizationHandleResponseData

        public init(data: Datadog.GoogleChatOrganizationHandleResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudiencesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GoogleChatTargetAudienceData]

        public init(data: [Datadog.GoogleChatTargetAudienceData]) {
            self.data = data
        }
    }
}
