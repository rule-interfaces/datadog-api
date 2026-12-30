public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfluentAccountUpdateRequestAttributes
        public let type: Datadog.ConfluentAccountUpdateRequestData.TypeValue

        public init(attributes: Datadog.ConfluentAccountUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .confluentCloudAccounts
        }

        private init(attributes: Datadog.ConfluentAccountUpdateRequestAttributes, type: Datadog.ConfluentAccountUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ConfluentAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfluentAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confluentCloudAccounts = "confluent-cloud-accounts"
    }
}
