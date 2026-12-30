public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentRunDataResponse: Hashable, Sendable, JSON.Coded {
        public var aggregateData: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var experimentId: String?
        public var id: String?
        public var runNumber: Int32?

        public init(aggregateData: JSON? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, experimentId: String? = nil, id: String? = nil, runNumber: Int32? = nil) {
            self.aggregateData = aggregateData
            self.createdAt = createdAt
            self.experimentId = experimentId
            self.id = id
            self.runNumber = runNumber
        }
    }
}
