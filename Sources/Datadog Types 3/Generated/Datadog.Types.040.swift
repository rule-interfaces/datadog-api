public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalIncidentSettingsAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var analyticsDashboardId: String?

        public init(analyticsDashboardId: String? = nil) {
            self.analyticsDashboardId = analyticsDashboardId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatCreateOrganizationHandleRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spaceResourceName: String

        public init(name: String, spaceResourceName: String) {
            self.name = name
            self.spaceResourceName = spaceResourceName
        }
    }
}
