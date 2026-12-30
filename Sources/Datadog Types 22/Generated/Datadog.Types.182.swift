public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackStateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringContentPackStateAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringContentPackStateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringContentPackStateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .contentPackState
        }

        private init(attributes: Datadog.SecurityMonitoringContentPackStateAttributes, id: String, type: Datadog.SecurityMonitoringContentPackStateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackStateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackStateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentPackState = "content_pack_state"
    }
}
