public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.GCPServiceAccount
        public let type: Datadog.GCPIntegration.TypeValue

        public init(credentials: Datadog.GCPServiceAccount) {
            self.credentials = credentials
            self.type = .gcp
        }

        private init(credentials: Datadog.GCPServiceAccount, type: Datadog.GCPIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.GCPIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp = "GCP"
    }
}
