public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagChangeEvent: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FeatureFlagChangeEventAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FeatureFlagChangeEvent.TypeValue

        public init(attributes: Datadog.FeatureFlagChangeEventAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .changeEvents
        }

        private init(attributes: Datadog.FeatureFlagChangeEventAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FeatureFlagChangeEvent.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FeatureFlagChangeEvent.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FeatureFlagChangeEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changeEvents = "change-events"
    }
}
