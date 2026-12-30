public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_20
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Datadog.DemUser
        public var journeyRum: Datadog.DemJourneyRum
        public var name: String
        public var orgId: Int64
        public var tags: [String]
        public var description: String?
        public var state: Datadog.DemJourneyState?
        public var testSuite: Datadog.DemTestSuiteNested?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Datadog.DemUser?
        public var variants: [Datadog.DemVariant]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Datadog.DemUser,
            journeyRum: Datadog.DemJourneyRum,
            name: String,
            orgId: Int64,
            tags: [String],
            description: String? = nil,
            state: Datadog.DemJourneyState? = nil,
            testSuite: Datadog.DemTestSuiteNested? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Datadog.DemUser? = nil,
            variants: [Datadog.DemVariant]? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.journeyRum = journeyRum
            self.name = name
            self.orgId = orgId
            self.tags = tags
            self.description = description
            self.state = state
            self.testSuite = testSuite
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.variants = variants
        }
    }
}
