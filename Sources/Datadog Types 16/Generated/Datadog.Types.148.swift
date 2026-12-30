public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfluentAccountResponseAttributes
        public var id: String
        public let type: Datadog.ConfluentAccountResponseData.TypeValue

        public init(attributes: Datadog.ConfluentAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .confluentCloudAccounts
        }

        private init(attributes: Datadog.ConfluentAccountResponseAttributes, id: String, type: Datadog.ConfluentAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ConfluentAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfluentAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confluentCloudAccounts = "confluent-cloud-accounts"
    }
}
