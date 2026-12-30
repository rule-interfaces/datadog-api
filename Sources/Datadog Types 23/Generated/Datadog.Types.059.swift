public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GoogleChatOrganizationData]

        public init(data: [Datadog.GoogleChatOrganizationData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatOrganizationData

        public init(data: Datadog.GoogleChatOrganizationData) {
            self.data = data
        }
    }
}
