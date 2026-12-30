public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieAccountResponseAttributes
        public var id: String
        public let type: Datadog.OpsgenieAccountResponseData.TypeValue

        public init(attributes: Datadog.OpsgenieAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .opsgenieAccount
        }

        private init(attributes: Datadog.OpsgenieAccountResponseAttributes, id: String, type: Datadog.OpsgenieAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OpsgenieAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieAccount = "opsgenie-account"
    }
}
