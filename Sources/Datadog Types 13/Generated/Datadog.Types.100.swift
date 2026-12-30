public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCancelResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryCancelResponseAttributes
        public var id: String
        public let type: Datadog.RUMRecoveryCancelResponseData.TypeValue

        public init(attributes: Datadog.RUMRecoveryCancelResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumRecoveryRequest
        }

        private init(attributes: Datadog.RUMRecoveryCancelResponseAttributes, id: String, type: Datadog.RUMRecoveryCancelResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRecoveryCancelResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryCancelResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumRecoveryRequest = "rum_recovery_request"
    }
}
