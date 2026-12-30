public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_15
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRowsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TableRowResourceData]
        public var links: Datadog.ListRowsResponseLinks
        public var meta: Datadog.ListRowsResponseMeta?

        public init(data: [Datadog.TableRowResourceData], links: Datadog.ListRowsResponseLinks, meta: Datadog.ListRowsResponseMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
