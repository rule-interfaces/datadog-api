public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigGoogleWorkspaceServiceAccount: Hashable, Sendable, JSON.Coded {
        public var clientEmail: String
        public var privateKey: String
        public var projectId: String
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(clientEmail: String, privateKey: String, projectId: String, type: String, additional: [String: JSON] = [:]) {
            self.clientEmail = clientEmail
            self.privateKey = privateKey
            self.projectId = projectId
            self.type = type
            self.additional = additional
        }
    }
}
