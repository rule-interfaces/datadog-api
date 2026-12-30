public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineSpikeProtectionProcessorMinimalThreshold: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes(Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes)
        indirect case observabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep(Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThreshold {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("threshold") {
                    return .observabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes(try Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("always_keep") {
                    return .observabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep(
                        try Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes(let value): try Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes.coder.json(value)

                case .observabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep(let value):
                    try Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
