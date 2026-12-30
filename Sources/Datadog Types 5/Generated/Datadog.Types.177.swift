public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageScheduledActionAttributes: Hashable, Sendable, JSON.Coded {
        public var at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Datadog.OnCallPageScheduledActionAttributes.TypeValue?

        public init(at: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: Datadog.OnCallPageScheduledActionAttributes.TypeValue? = nil) {
            self.at = at
            self.type = type
        }
    }
}

extension Datadog.OnCallPageScheduledActionAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "escalate": .escalate
            case "resolve": .resolve
            case "release": .release
            case "retrigger": .retrigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .escalate: "escalate"
        case .resolve: "resolve"
        case .release: "release"
        case .retrigger: "retrigger"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageScheduledActionAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case escalate
        case resolve
        case release
        case retrigger
        case other(String)
    }
}
