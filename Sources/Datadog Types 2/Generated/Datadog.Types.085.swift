public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentAttributes: Hashable, Sendable, JSON.Coded {
        public var appVersionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(appVersionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.appVersionId = appVersionId
        }
    }
}
