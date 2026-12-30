public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CILogItem: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var message: String
        public var pipelineUniqueId: String
        public var ddtags: String?
        public var lineNumber: Int64?
        public var providerName: String?
        public var sectionName: String?
        public var status: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: Datadog.CILogAttributeValue]

        public init(
            jobId: String,
            message: String,
            pipelineUniqueId: String,
            ddtags: String? = nil,
            lineNumber: Int64? = nil,
            providerName: String? = nil,
            sectionName: String? = nil,
            status: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: Datadog.CILogAttributeValue] = [:]
        ) {
            self.jobId = jobId
            self.message = message
            self.pipelineUniqueId = pipelineUniqueId
            self.ddtags = ddtags
            self.lineNumber = lineNumber
            self.providerName = providerName
            self.sectionName = sectionName
            self.status = status
            self.timestamp = timestamp
            self.additional = additional
        }
    }
}
