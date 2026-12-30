public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirusTotalIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.VirusTotalIntegrationUpdate.TypeValue
        public var credentials: Datadog.VirusTotalAPIKeyUpdate?

        public init(credentials: Datadog.VirusTotalAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .virusTotal
        }

        private init(type: Datadog.VirusTotalIntegrationUpdate.TypeValue, credentials: Datadog.VirusTotalAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.VirusTotalIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.VirusTotalIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case virusTotal = "VirusTotal"
    }
}
