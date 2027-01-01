public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpResponse: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppKeyRegistrationsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var totalFiltered: Int64?

        public init(total: Int64? = nil, totalFiltered: Int64? = nil) {
            self.total = total
            self.totalFiltered = totalFiltered
        }
    }
}
