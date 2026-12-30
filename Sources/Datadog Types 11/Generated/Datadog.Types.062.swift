public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentResultsV2MetaDTO: Hashable, Sendable, JSON.Coded {
        public var resultRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var evsiContext: Datadog.ExperimentsEVSIContext?
        public var isStale: Bool?
        public var resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var staleReasons: [String]?

        public init(
            resultRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            evsiContext: Datadog.ExperimentsEVSIContext? = nil,
            isStale: Bool? = nil,
            resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            staleReasons: [String]? = nil
        ) {
            self.resultRunId = resultRunId
            self.evsiContext = evsiContext
            self.isStale = isStale
            self.resultsLastUpdated = resultsLastUpdated
            self.staleReasons = staleReasons
        }
    }
}
