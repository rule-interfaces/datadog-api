public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCreateResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryCreateResponseAttributes
        public var id: String
        public let type: Datadog.RUMRecoveryCreateResponseData.TypeValue

        public init(attributes: Datadog.RUMRecoveryCreateResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumRecoveryRequest
        }

        private init(attributes: Datadog.RUMRecoveryCreateResponseAttributes, id: String, type: Datadog.RUMRecoveryCreateResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRecoveryCreateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryCreateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumRecoveryRequest = "rum_recovery_request"
    }
}
