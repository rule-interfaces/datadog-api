public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var signalId: String
        public var rerun: Bool?

        public init(signalId: String, rerun: Bool? = nil) {
            self.signalId = signalId
            self.rerun = rerun
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachDomainAddRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
