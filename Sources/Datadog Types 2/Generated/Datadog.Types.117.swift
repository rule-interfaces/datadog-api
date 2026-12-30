public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyTestSuiteResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var droppedTestIds: [String]?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, droppedTestIds: [String]? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.droppedTestIds = droppedTestIds
        }
    }
}
