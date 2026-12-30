public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieServiceResponseAttributes
        public var id: String
        public let type: Datadog.OpsgenieServiceResponseData.TypeValue

        public init(attributes: Datadog.OpsgenieServiceResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .opsgenieService
        }

        private init(attributes: Datadog.OpsgenieServiceResponseAttributes, id: String, type: Datadog.OpsgenieServiceResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpsgenieServiceResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieServiceResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieService = "opsgenie-service"
    }
}
