public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var features: Datadog.FleetAccessScopeFeatures
        public var query: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String?
        public var updatedBy: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            features: Datadog.FleetAccessScopeFeatures,
            query: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.features = features
            self.query = query
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.updatedBy = updatedBy
        }
    }
}
