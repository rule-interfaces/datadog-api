public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SyntheticsDowntimeDataAttributesResponse
        public var id: String
        public let type: Datadog.SyntheticsDowntimeData.TypeValue

        public init(attributes: Datadog.SyntheticsDowntimeDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .downtime
        }

        private init(attributes: Datadog.SyntheticsDowntimeDataAttributesResponse, id: String, type: Datadog.SyntheticsDowntimeData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SyntheticsDowntimeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsDowntimeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtime
    }
}
