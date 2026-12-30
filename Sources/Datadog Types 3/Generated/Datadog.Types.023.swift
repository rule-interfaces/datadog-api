public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateExperimentHoldoutOrderV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var holdoutIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(holdoutIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.holdoutIds = holdoutIds
        }
    }
}
