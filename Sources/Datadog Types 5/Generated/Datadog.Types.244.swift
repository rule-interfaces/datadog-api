public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAwsAuth: Hashable, Sendable, JSON.Coded {
        public var assumeRole: String?
        public var externalId: String?
        public var sessionName: String?

        public init(assumeRole: String? = nil, externalId: String? = nil, sessionName: String? = nil) {
            self.assumeRole = assumeRole
            self.externalId = externalId
            self.sessionName = sessionName
        }
    }
}
