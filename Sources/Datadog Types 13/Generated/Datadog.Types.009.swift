public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieAccountUpdateAttributes
        public var id: String
        public let type: Datadog.OpsgenieAccountUpdateData.TypeValue

        public init(attributes: Datadog.OpsgenieAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .opsgenieAccount
        }

        private init(attributes: Datadog.OpsgenieAccountUpdateAttributes, id: String, type: Datadog.OpsgenieAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpsgenieAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieAccount = "opsgenie-account"
    }
}
