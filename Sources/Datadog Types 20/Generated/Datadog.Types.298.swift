public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GCPIntegrationUpdate.TypeValue
        public var credentials: Datadog.GCPServiceAccountUpdate?

        public init(credentials: Datadog.GCPServiceAccountUpdate? = nil) {
            self.credentials = credentials
            self.type = .gcp
        }

        private init(type: Datadog.GCPIntegrationUpdate.TypeValue, credentials: Datadog.GCPServiceAccountUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.GCPIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp = "GCP"
    }
}
