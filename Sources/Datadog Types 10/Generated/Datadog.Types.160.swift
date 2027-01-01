public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostRecommendationDataAttributes: Hashable, Sendable, JSON.Coded {
        public var cloudProvider: String?
        public var custom: JSON?
        public var dailyCost: Datadog.CostRecommendationDataAttributesDailyCost?
        public var ddResourceKey: String?
        public var effort: String?
        public var potentialDailySavings: Datadog.CostRecommendationDataAttributesPotentialDailySavings?
        public var recommendationType: String?
        public var recommenderId: String?
        public var resourceId: String?
        public var resourceType: String?
        public var risk: String?
        public var status: String?
        public var tag: [String: [String]]?
        public var tags: [String]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cloudProvider: String? = nil,
            custom: JSON? = nil,
            dailyCost: Datadog.CostRecommendationDataAttributesDailyCost? = nil,
            ddResourceKey: String? = nil,
            effort: String? = nil,
            potentialDailySavings: Datadog.CostRecommendationDataAttributesPotentialDailySavings? = nil,
            recommendationType: String? = nil,
            recommenderId: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            risk: String? = nil,
            status: String? = nil,
            tag: [String: [String]]? = nil,
            tags: [String]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cloudProvider = cloudProvider
            self.custom = custom
            self.dailyCost = dailyCost
            self.ddResourceKey = ddResourceKey
            self.effort = effort
            self.potentialDailySavings = potentialDailySavings
            self.recommendationType = recommendationType
            self.recommenderId = recommenderId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.risk = risk
            self.status = status
            self.tag = tag
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
