public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetSchedulesV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetSchedulesV2Page?

        public init(page: Datadog.FleetSchedulesV2Page? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderListMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FolderPage

        public init(page: Datadog.FolderPage) {
            self.page = page
        }
    }
}
