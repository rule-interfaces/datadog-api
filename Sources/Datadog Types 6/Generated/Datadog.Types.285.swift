public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAudienceSegmentSubquery: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(name: String, segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.name = name
            self.segmentId = segmentId
        }
    }
}
