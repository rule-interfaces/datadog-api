public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationMitigationAction: Hashable, Sendable, JSON.Coded {
        public var applied: Bool
        public var id: String
        public var source: String
        public var sourceConnected: Bool
        public var appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appliedBy: String?
        public var fqn: String?
        public var name: String?
        public var resource: String?
        public var target: String?

        public init(
            applied: Bool,
            id: String,
            source: String,
            sourceConnected: Bool,
            appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appliedBy: String? = nil,
            fqn: String? = nil,
            name: String? = nil,
            resource: String? = nil,
            target: String? = nil
        ) {
            self.applied = applied
            self.id = id
            self.source = source
            self.sourceConnected = sourceConnected
            self.appliedAt = appliedAt
            self.appliedBy = appliedBy
            self.fqn = fqn
            self.name = name
            self.resource = resource
            self.target = target
        }
    }
}
