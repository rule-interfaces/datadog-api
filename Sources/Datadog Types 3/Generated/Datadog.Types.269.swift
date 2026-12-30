public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestionExperimentAction: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var version: Int64

        public init(action: String, experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, version: Int64) {
            self.action = action
            self.experimentId = experimentId
            self.version = version
        }
    }
}
