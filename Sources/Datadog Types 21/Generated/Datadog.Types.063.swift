public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ModelLabProjectData]
        public var meta: Datadog.ModelLabPageMeta
        public var links: Datadog.ModelLabPaginationLinks?

        public init(data: [Datadog.ModelLabProjectData], meta: Datadog.ModelLabPageMeta, links: Datadog.ModelLabPaginationLinks? = nil) {
            self.data = data
            self.meta = meta
            self.links = links
        }
    }
}
