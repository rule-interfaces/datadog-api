public import Coder
public import Datadog_Types_1
public import Datadog_Types_23
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchBanditV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsPatchBanditV2RequestDataAttributes
        public let type: Datadog.ExperimentsPatchBanditV2RequestData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.ExperimentsPatchBanditV2RequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .bandits
        }

        private init(attributes: Datadog.ExperimentsPatchBanditV2RequestDataAttributes, type: Datadog.ExperimentsPatchBanditV2RequestData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsPatchBanditV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPatchBanditV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bandits
    }
}
