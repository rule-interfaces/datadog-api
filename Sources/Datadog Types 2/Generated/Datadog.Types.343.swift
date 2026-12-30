public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksDataObservabilityJobsMonitoringIntegrationDataflowSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var ddApiKeyId: String?
        public var ddApiKeySecret: String?
        public var djmGlobalInitScriptEnabled: Bool?
        public var scriptGpumEnabled: Bool?
        public var scriptLogsEnabled: Bool?
        public var serverlessJobsEnabled: Bool?

        public init(
            ddApiKeyId: String? = nil,
            ddApiKeySecret: String? = nil,
            djmGlobalInitScriptEnabled: Bool? = nil,
            scriptGpumEnabled: Bool? = nil,
            scriptLogsEnabled: Bool? = nil,
            serverlessJobsEnabled: Bool? = nil
        ) {
            self.ddApiKeyId = ddApiKeyId
            self.ddApiKeySecret = ddApiKeySecret
            self.djmGlobalInitScriptEnabled = djmGlobalInitScriptEnabled
            self.scriptGpumEnabled = scriptGpumEnabled
            self.scriptLogsEnabled = scriptLogsEnabled
            self.serverlessJobsEnabled = serverlessJobsEnabled
        }
    }
}
