public import Coder
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionAttributes: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.SyntheticsTestVersionAuthor?
        public var changeMetadata: [Datadog.SyntheticsTestVersionChangeMetadataItem]?
        public var payload: JSON?
        public var versionPayloadCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            author: Datadog.SyntheticsTestVersionAuthor? = nil,
            changeMetadata: [Datadog.SyntheticsTestVersionChangeMetadataItem]? = nil,
            payload: JSON? = nil,
            versionPayloadCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.author = author
            self.changeMetadata = changeMetadata
            self.payload = payload
            self.versionPayloadCreatedAt = versionPayloadCreatedAt
        }
    }
}
