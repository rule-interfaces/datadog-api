public import Coder
public import Datadog_Types_1
public import Datadog_Types_22
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionChangeAttributes: Hashable, Sendable, JSON.Coded {
        public var authorUuid: String?
        public var changeMetadata: [Datadog.SyntheticsTestVersionChangeMetadataItem]?
        public var versionNumber: Int64?
        public var versionPayloadCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            authorUuid: String? = nil,
            changeMetadata: [Datadog.SyntheticsTestVersionChangeMetadataItem]? = nil,
            versionNumber: Int64? = nil,
            versionPayloadCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.authorUuid = authorUuid
            self.changeMetadata = changeMetadata
            self.versionNumber = versionNumber
            self.versionPayloadCreatedAt = versionPayloadCreatedAt
        }
    }
}
