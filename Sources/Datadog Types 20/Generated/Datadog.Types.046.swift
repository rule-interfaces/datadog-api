public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateHoldoutV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsUpdateHoldoutV2RequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsUpdateHoldoutV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsUpdateHoldoutV2RequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .holdouts
        }

        private init(attributes: Datadog.ExperimentsUpdateHoldoutV2RequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsUpdateHoldoutV2RequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsUpdateHoldoutV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsUpdateHoldoutV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holdouts
    }
}
