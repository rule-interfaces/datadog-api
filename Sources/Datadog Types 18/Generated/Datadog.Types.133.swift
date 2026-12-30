public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryRequestAttributes
        public var id: String
        public let type: Datadog.RUMRecoveryRequestData.TypeValue

        public init(attributes: Datadog.RUMRecoveryRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumRecoveryRequest
        }

        private init(attributes: Datadog.RUMRecoveryRequestAttributes, id: String, type: Datadog.RUMRecoveryRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRecoveryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumRecoveryRequest = "rum_recovery_request"
    }
}
