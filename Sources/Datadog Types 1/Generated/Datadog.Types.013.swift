public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanceledDowntimesIds: Hashable, Sendable, JSON.Coded {
        public var cancelledIds: [Int64]?

        public init(cancelledIds: [Int64]? = nil) {
            self.cancelledIds = cancelledIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountCreateResponse: Hashable, Sendable, JSON.Coded {
        public var externalId: String?

        public init(externalId: String? = nil) {
            self.externalId = externalId
        }
    }
}
