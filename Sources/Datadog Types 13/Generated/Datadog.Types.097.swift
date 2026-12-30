public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryCountResponseAttributes
        public var id: String
        public let type: Datadog.RUMRecoveryCountResponseData.TypeValue

        public init(attributes: Datadog.RUMRecoveryCountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumRecoveryCount
        }

        private init(attributes: Datadog.RUMRecoveryCountResponseAttributes, id: String, type: Datadog.RUMRecoveryCountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRecoveryCountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryCountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumRecoveryCount = "rum_recovery_count"
    }
}
