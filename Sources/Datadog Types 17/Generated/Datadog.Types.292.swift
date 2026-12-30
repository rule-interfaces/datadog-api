public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleErrorStack: Hashable, Sendable, JSON.Coded {
        public var frames: [Datadog.IssueSampleStackFrame]?
        public var language: String?

        public init(frames: [Datadog.IssueSampleStackFrame]? = nil, language: String? = nil) {
            self.frames = frames
            self.language = language
        }
    }
}
