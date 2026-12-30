public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAttachExperimentHoldoutV2RequestData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsAttachExperimentHoldoutV2RequestData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.type = .experimentHoldouts
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsAttachExperimentHoldoutV2RequestData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsAttachExperimentHoldoutV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsAttachExperimentHoldoutV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentHoldouts = "experiment-holdouts"
    }
}
