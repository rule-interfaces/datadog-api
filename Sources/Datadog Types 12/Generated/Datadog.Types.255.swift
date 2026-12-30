public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveDestinationGCS: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var integration: Datadog.LogsArchiveIntegrationGCS
        public let type: Datadog.LogsArchiveDestinationGCS.TypeValue
        public var path: String?

        public init(bucket: String, integration: Datadog.LogsArchiveIntegrationGCS, path: String? = nil) {
            self.bucket = bucket
            self.integration = integration
            self.path = path
            self.type = .gcs
        }

        private init(bucket: String, integration: Datadog.LogsArchiveIntegrationGCS, type: Datadog.LogsArchiveDestinationGCS.TypeValue, path: String?) {
            self.bucket = bucket
            self.integration = integration
            self.type = type
            self.path = path
        }
    }
}

extension Datadog.LogsArchiveDestinationGCS.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArchiveDestinationGCS {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcs
    }
}
