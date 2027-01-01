public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Datadog.DeploymentGateResponseDataAttributesCreatedBy
        public var dryRun: Bool
        public var env: String
        public var identifier: String
        public var service: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Datadog.DeploymentGateResponseDataAttributesUpdatedBy?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Datadog.DeploymentGateResponseDataAttributesCreatedBy,
            dryRun: Bool,
            env: String,
            identifier: String,
            service: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Datadog.DeploymentGateResponseDataAttributesUpdatedBy? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.dryRun = dryRun
            self.env = env
            self.identifier = identifier
            self.service = service
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
