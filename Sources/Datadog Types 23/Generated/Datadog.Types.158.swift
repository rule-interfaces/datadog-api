public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SyntheticsDowntimeDataAttributesRequest
        public let type: Datadog.SyntheticsDowntimeDataRequest.TypeValue

        public init(attributes: Datadog.SyntheticsDowntimeDataAttributesRequest) {
            self.attributes = attributes
            self.type = .downtime
        }

        private init(attributes: Datadog.SyntheticsDowntimeDataAttributesRequest, type: Datadog.SyntheticsDowntimeDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SyntheticsDowntimeDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsDowntimeDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtime
    }
}
