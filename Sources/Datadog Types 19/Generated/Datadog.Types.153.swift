import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalTriageUpdateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityMonitoringSignalTriageUpdateData.TypeValue.signalMetadata)
        public let type: Datadog.SecurityMonitoringSignalTriageUpdateData.TypeValue
        public var attributes: Datadog.SecurityMonitoringSignalTriageAttributes?
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringSignalTriageAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .signalMetadata
        }

        private init(type: Datadog.SecurityMonitoringSignalTriageUpdateData.TypeValue, attributes: Datadog.SecurityMonitoringSignalTriageAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringSignalTriageUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignalTriageUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalMetadata = "signal_metadata"
    }
}
