import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkStateUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes
        public var id: String
        @Absent(Datadog.SecurityMonitoringSignalsBulkStateUpdateData.TypeValue.signal)
        public let type: Datadog.SecurityMonitoringSignalsBulkStateUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .signal
        }

        private init(attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes, id: String, type: Datadog.SecurityMonitoringSignalsBulkStateUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSignalsBulkStateUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignalsBulkStateUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signal
    }
}
