public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieServiceCreateAttributes
        public let type: Datadog.OpsgenieServiceCreateData.TypeValue

        public init(attributes: Datadog.OpsgenieServiceCreateAttributes) {
            self.attributes = attributes
            self.type = .opsgenieService
        }

        private init(attributes: Datadog.OpsgenieServiceCreateAttributes, type: Datadog.OpsgenieServiceCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpsgenieServiceCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieServiceCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieService = "opsgenie-service"
    }
}
