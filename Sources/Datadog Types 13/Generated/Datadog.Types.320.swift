public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineMetricValue: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineGeneratedMetricIncrementByOne(Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne)
        indirect case observabilityPipelineGeneratedMetricIncrementByField(Datadog.ObservabilityPipelineGeneratedMetricIncrementByField)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineMetricValue {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("increment_by_field") {
                    return .observabilityPipelineGeneratedMetricIncrementByField(try Datadog.ObservabilityPipelineGeneratedMetricIncrementByField.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("increment_by_one") {
                    return .observabilityPipelineGeneratedMetricIncrementByOne(try Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineGeneratedMetricIncrementByOne(let value): try Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne.coder.json(value)
                case .observabilityPipelineGeneratedMetricIncrementByField(let value): try Datadog.ObservabilityPipelineGeneratedMetricIncrementByField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
