public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIoCIndicatorResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetIoCIndicatorResponseData?

        @inline(never)
        public init(data: Datadog.GetIoCIndicatorResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCExplorerListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IoCExplorerListResponseData?

        public init(data: Datadog.IoCExplorerListResponseData? = nil) {
            self.data = data
        }
    }
}
