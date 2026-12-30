public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderDetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderDetailData
        public var included: [Datadog.FolderItemData]?

        public init(data: Datadog.FolderDetailData, included: [Datadog.FolderItemData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FormData

        @inline(never)
        public init(data: Datadog.FormData) {
            self.data = data
        }
    }
}
