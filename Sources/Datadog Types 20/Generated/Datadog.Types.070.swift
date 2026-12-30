public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FolderData]
        public var meta: Datadog.FolderListMeta

        public init(data: [Datadog.FolderData], meta: Datadog.FolderListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderData

        public init(data: Datadog.FolderData) {
            self.data = data
        }
    }
}
