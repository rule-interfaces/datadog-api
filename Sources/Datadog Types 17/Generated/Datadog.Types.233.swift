public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCExplorerListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IoCIndicator]?
        public var metadata: Datadog.IoCExplorerListResponseMetadata?
        public var paging: Datadog.IoCExplorerListResponsePaging?

        public init(data: [Datadog.IoCIndicator]? = nil, metadata: Datadog.IoCExplorerListResponseMetadata? = nil, paging: Datadog.IoCExplorerListResponsePaging? = nil) {
            self.data = data
            self.metadata = metadata
            self.paging = paging
        }
    }
}
