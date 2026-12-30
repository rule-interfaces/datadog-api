public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirusTotalIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.VirusTotalAPIKey
        public let type: Datadog.VirusTotalIntegration.TypeValue

        public init(credentials: Datadog.VirusTotalAPIKey) {
            self.credentials = credentials
            self.type = .virusTotal
        }

        private init(credentials: Datadog.VirusTotalAPIKey, type: Datadog.VirusTotalIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.VirusTotalIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.VirusTotalIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case virusTotal = "VirusTotal"
    }
}
