import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkAssigneeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateAttributes
        public var id: String
        @Absent(Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData.TypeValue.signal)
        public let type: Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .signal
        }

        private init(attributes: Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateAttributes, id: String, type: Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signal
    }
}
