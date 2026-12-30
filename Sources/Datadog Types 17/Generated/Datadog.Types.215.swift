public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsUpsertAnnotationItem: Hashable, Sendable, JSON.Coded {
        public var interactionId: String
        public var labelValues: [Datadog.LLMObsAnnotationLabelValue]
        public var annotator: String?

        public init(interactionId: String, labelValues: [Datadog.LLMObsAnnotationLabelValue], annotator: String? = nil) {
            self.interactionId = interactionId
            self.labelValues = labelValues
            self.annotator = annotator
        }
    }
}
