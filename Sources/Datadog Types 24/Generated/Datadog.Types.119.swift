public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ApplicationSecurityWafExclusionFilterResource]?

        public init(data: [Datadog.ApplicationSecurityWafExclusionFilterResource]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafExclusionFilterResource?

        public init(data: Datadog.ApplicationSecurityWafExclusionFilterResource? = nil) {
            self.data = data
        }
    }
}
