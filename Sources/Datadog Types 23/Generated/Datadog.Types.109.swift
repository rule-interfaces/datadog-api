public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMApplicationList]?

        public init(data: [Datadog.RUMApplicationList]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMApplication?

        public init(data: Datadog.RUMApplication? = nil) {
            self.data = data
        }
    }
}
