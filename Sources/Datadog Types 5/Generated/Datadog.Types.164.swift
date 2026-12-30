public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabArtifactInfo: Hashable, Sendable, JSON.Coded {
        public var artifactPath: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var filename: String
        public var fileSize: Int64?

        public init(artifactPath: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, filename: String, fileSize: Int64? = nil) {
            self.artifactPath = artifactPath
            self.createdAt = createdAt
            self.filename = filename
            self.fileSize = fileSize
        }
    }
}
