public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveDestinationAzure: Hashable, Sendable, JSON.Coded {
        public var container: String
        public var integration: Datadog.LogsArchiveIntegrationAzure
        public var storageAccount: String
        public let type: Datadog.LogsArchiveDestinationAzure.TypeValue
        public var path: String?
        public var region: String?

        public init(container: String, integration: Datadog.LogsArchiveIntegrationAzure, storageAccount: String, path: String? = nil, region: String? = nil) {
            self.container = container
            self.integration = integration
            self.storageAccount = storageAccount
            self.path = path
            self.region = region
            self.type = .azure
        }

        private init(container: String, integration: Datadog.LogsArchiveIntegrationAzure, storageAccount: String, type: Datadog.LogsArchiveDestinationAzure.TypeValue, path: String?, region: String?) {
            self.container = container
            self.integration = integration
            self.storageAccount = storageAccount
            self.type = type
            self.path = path
            self.region = region
        }
    }
}

extension Datadog.LogsArchiveDestinationAzure.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArchiveDestinationAzure {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}
