public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOListResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SLOListResponseMetadataPage?

        public init(page: Datadog.SLOListResponseMetadataPage? = nil) {
            self.page = page
        }
    }
}
