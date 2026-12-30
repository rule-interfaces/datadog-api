public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieServiceUpdateAttributes
        public var id: String
        public let type: Datadog.OpsgenieServiceUpdateData.TypeValue

        public init(attributes: Datadog.OpsgenieServiceUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .opsgenieService
        }

        private init(attributes: Datadog.OpsgenieServiceUpdateAttributes, id: String, type: Datadog.OpsgenieServiceUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpsgenieServiceUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieServiceUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieService = "opsgenie-service"
    }
}
