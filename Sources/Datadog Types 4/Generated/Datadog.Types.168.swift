public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct LLMObsDatasetVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var datasetId: String
        public var versionNumber: Int32
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(datasetId: String, versionNumber: Int32, lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.datasetId = datasetId
            self.versionNumber = versionNumber
            self.lastUsed = lastUsed
        }
    }
}
