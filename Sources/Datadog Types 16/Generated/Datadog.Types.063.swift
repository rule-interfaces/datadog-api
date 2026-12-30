public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfluentAccountCreateRequestAttributes
        public let type: Datadog.ConfluentAccountCreateRequestData.TypeValue

        public init(attributes: Datadog.ConfluentAccountCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .confluentCloudAccounts
        }

        private init(attributes: Datadog.ConfluentAccountCreateRequestAttributes, type: Datadog.ConfluentAccountCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ConfluentAccountCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfluentAccountCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confluentCloudAccounts = "confluent-cloud-accounts"
    }
}
