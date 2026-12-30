public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityServicesMetadata: Hashable, Sendable, JSON.Coded {
        public var numServicesWithAppsec: Int64

        public init(numServicesWithAppsec: Int64) {
            self.numServicesWithAppsec = numServicesWithAppsec
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssigneeRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assigneeId: String?

        public init(assigneeId: String? = nil) {
            self.assigneeId = assigneeId
        }
    }
}
