public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigTarget: Hashable, Sendable, JSON.Coded {
        public var applicationName: String
        public var enabled: Bool
        public var evalScope: Datadog.LLMObsCustomEvalConfigTarget.EvalScope?
        public var experimentProjectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var filter: String?
        public var rootSpansOnly: Bool?
        public var samplingPercentage: Double?

        public init(
            applicationName: String,
            enabled: Bool,
            evalScope: Datadog.LLMObsCustomEvalConfigTarget.EvalScope? = nil,
            experimentProjectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            filter: String? = nil,
            rootSpansOnly: Bool? = nil,
            samplingPercentage: Double? = nil
        ) {
            self.applicationName = applicationName
            self.enabled = enabled
            self.evalScope = evalScope
            self.experimentProjectIds = experimentProjectIds
            self.filter = filter
            self.rootSpansOnly = rootSpansOnly
            self.samplingPercentage = samplingPercentage
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigTarget.EvalScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "span": .span
            case "trace": .trace
            case "trace_fan_out": .traceFanOut
            case "session": .session
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .span: "span"
        case .trace: "trace"
        case .traceFanOut: "trace_fan_out"
        case .session: "session"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigTarget {
    public enum EvalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case span
        case trace
        case traceFanOut
        case session
        case other(String)
    }
}
