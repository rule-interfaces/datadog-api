public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertAndPublishFormVersionUpsertParams: Hashable, Sendable, JSON.Coded {
        public var etag: String

        public init(etag: String) {
            self.etag = etag
        }
    }
}
