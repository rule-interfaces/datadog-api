public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var denominatorQuery: Datadog.UnitCostQueryDefinition
        public var denominatorType: String
        public var name: String
        public var numeratorQuery: Datadog.UnitCostQueryDefinition
        public var orgId: Int64
        public var unitLabel: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            denominatorQuery: Datadog.UnitCostQueryDefinition,
            denominatorType: String,
            name: String,
            numeratorQuery: Datadog.UnitCostQueryDefinition,
            orgId: Int64,
            unitLabel: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.denominatorQuery = denominatorQuery
            self.denominatorType = denominatorType
            self.name = name
            self.numeratorQuery = numeratorQuery
            self.orgId = orgId
            self.unitLabel = unitLabel
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.description = description
        }
    }
}
