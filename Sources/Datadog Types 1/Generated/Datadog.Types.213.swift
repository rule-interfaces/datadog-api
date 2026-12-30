public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureResponseScope: Hashable, Sendable, JSON.Coded {
        public var tags: [String: String]?
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(tags: [String: String]? = nil, teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.tags = tags
            self.teamId = teamId
            self.userId = userId
        }
    }
}
