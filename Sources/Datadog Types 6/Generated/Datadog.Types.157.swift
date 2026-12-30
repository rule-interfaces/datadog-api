public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryBatchCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: String
        public let requestType: Datadog.RUMRecoveryBatchCreateAttributes.RequestType
        public var to: Int64
        public var estimatedCount: Int64?

        public init(from: Int64, query: String, to: Int64, estimatedCount: Int64? = nil) {
            self.from = from
            self.query = query
            self.to = to
            self.estimatedCount = estimatedCount
            self.requestType = .batch
        }

        private init(from: Int64, query: String, requestType: Datadog.RUMRecoveryBatchCreateAttributes.RequestType, to: Int64, estimatedCount: Int64?) {
            self.from = from
            self.query = query
            self.requestType = requestType
            self.to = to
            self.estimatedCount = estimatedCount
        }
    }
}

extension Datadog.RUMRecoveryBatchCreateAttributes.RequestType {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryBatchCreateAttributes {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}
