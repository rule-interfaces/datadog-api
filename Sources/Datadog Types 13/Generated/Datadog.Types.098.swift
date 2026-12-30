public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryBatchListData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryBatchListAttributes
        public var id: String
        public let type: Datadog.RUMRecoveryBatchListData.TypeValue

        public init(attributes: Datadog.RUMRecoveryBatchListAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumBatchRecoveryRequest
        }

        private init(attributes: Datadog.RUMRecoveryBatchListAttributes, id: String, type: Datadog.RUMRecoveryBatchListData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRecoveryBatchListData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryBatchListData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumBatchRecoveryRequest = "rum_batch_recovery_request"
    }
}
