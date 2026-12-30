public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleFrameLink: Hashable, Sendable, JSON.Coded {
        public var codeLocation: Datadog.IssueSampleGitFileLocation
        public var frameId: Int64

        public init(codeLocation: Datadog.IssueSampleGitFileLocation, frameId: Int64) {
            self.codeLocation = codeLocation
            self.frameId = frameId
        }
    }
}
