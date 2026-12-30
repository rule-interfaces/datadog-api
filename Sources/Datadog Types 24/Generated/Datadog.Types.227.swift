public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_23
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum SyntheticsAPIStep: Hashable, Sendable, JSON.Coded {
        indirect case syntheticsApiTestStep(Datadog.SyntheticsAPITestStep)
        indirect case syntheticsApiWaitStep(Datadog.SyntheticsAPIWaitStep)
        indirect case syntheticsApiSubtestStep(Datadog.SyntheticsAPISubtestStep)
        case other(JSON)
    }
}

extension Datadog.SyntheticsAPIStep {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["subtype"] == .string("wait") { return .syntheticsApiWaitStep(try Datadog.SyntheticsAPIWaitStep.coder.parse(json: json)) }
                if json.isObject && json["subtype"] == .string("playSubTest") { return .syntheticsApiSubtestStep(try Datadog.SyntheticsAPISubtestStep.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["assertions", "request", "name", "subtype"]) { return .syntheticsApiTestStep(try Datadog.SyntheticsAPITestStep.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .syntheticsApiTestStep(let value): try Datadog.SyntheticsAPITestStep.coder.json(value)
                case .syntheticsApiWaitStep(let value): try Datadog.SyntheticsAPIWaitStep.coder.json(value)
                case .syntheticsApiSubtestStep(let value): try Datadog.SyntheticsAPISubtestStep.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
