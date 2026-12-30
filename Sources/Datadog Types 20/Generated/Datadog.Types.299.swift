public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum CIAppCreatePipelineEventRequestAttributesResource: Hashable, Sendable, JSON.Coded {
        indirect case ciAppPipelineEventPipeline(Datadog.CIAppPipelineEventPipeline)
        indirect case ciAppPipelineEventStage(Datadog.CIAppPipelineEventStage)
        indirect case ciAppPipelineEventJob(Datadog.CIAppPipelineEventJob)
        indirect case ciAppPipelineEventStep(Datadog.CIAppPipelineEventStep)
        case other(JSON)
    }
}

extension Datadog.CIAppCreatePipelineEventRequestAttributesResource {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["level"] == .string("stage") { return .ciAppPipelineEventStage(try Datadog.CIAppPipelineEventStage.coder.parse(json: json)) }
                if json.isObject && json["level"] == .string("step") { return .ciAppPipelineEventStep(try Datadog.CIAppPipelineEventStep.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ciAppPipelineEventPipeline(try Datadog.CIAppPipelineEventPipeline.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .ciAppPipelineEventJob(try Datadog.CIAppPipelineEventJob.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ciAppPipelineEventPipeline(let value): try Datadog.CIAppPipelineEventPipeline.coder.json(value)
                case .ciAppPipelineEventStage(let value): try Datadog.CIAppPipelineEventStage.coder.json(value)
                case .ciAppPipelineEventJob(let value): try Datadog.CIAppPipelineEventJob.coder.json(value)
                case .ciAppPipelineEventStep(let value): try Datadog.CIAppPipelineEventStep.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
