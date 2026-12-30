public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RetentionFilter?

        public init(data: Datadog.RetentionFilter? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RetentionFilterAll?

        public init(data: Datadog.RetentionFilterAll? = nil) {
            self.data = data
        }
    }
}
