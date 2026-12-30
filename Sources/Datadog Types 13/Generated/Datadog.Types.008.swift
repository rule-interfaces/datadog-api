public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OpsgenieAccountCreateAttributes
        public let type: Datadog.OpsgenieAccountCreateData.TypeValue

        public init(attributes: Datadog.OpsgenieAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .opsgenieAccount
        }

        private init(attributes: Datadog.OpsgenieAccountCreateAttributes, type: Datadog.OpsgenieAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OpsgenieAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OpsgenieAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsgenieAccount = "opsgenie-account"
    }
}
