public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct LLMObsDatasetRecordDataResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var datasetId: String
        public var id: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expectedOutput: Datadog.AnyValue?
        public var input: Datadog.AnyValue?
        public var metadata: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            datasetId: String,
            id: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expectedOutput: Datadog.AnyValue? = nil,
            input: Datadog.AnyValue? = nil,
            metadata: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.id = id
            self.updatedAt = updatedAt
            self.expectedOutput = expectedOutput
            self.input = input
            self.metadata = metadata
        }
    }
}
