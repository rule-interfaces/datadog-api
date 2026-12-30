public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ArchiveSearchResponseData]
        public var meta: Datadog.ArchiveSearchListResponseMeta?

        public init(data: [Datadog.ArchiveSearchResponseData], meta: Datadog.ArchiveSearchListResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
