public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudLogsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var enabledServices: [String]?

        public init(enabledServices: [String]? = nil) {
            self.enabledServices = enabledServices
        }
    }
}
