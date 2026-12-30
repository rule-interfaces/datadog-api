public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyUsageAttributionPagination: Hashable, Sendable, JSON.Coded {
        public var nextRecordId: String?

        public init(nextRecordId: String? = nil) {
            self.nextRecordId = nextRecordId
        }
    }
}
