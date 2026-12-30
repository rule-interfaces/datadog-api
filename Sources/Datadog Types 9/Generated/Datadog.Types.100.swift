public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsServicesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AWSLogsServicesResponseData.TypeValue
        public var attributes: Datadog.AWSLogsServicesResponseAttributes?

        public init(id: String, attributes: Datadog.AWSLogsServicesResponseAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .logsServices
        }

        private init(id: String, type: Datadog.AWSLogsServicesResponseData.TypeValue, attributes: Datadog.AWSLogsServicesResponseAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AWSLogsServicesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSLogsServicesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsServices = "logs_services"
    }
}
