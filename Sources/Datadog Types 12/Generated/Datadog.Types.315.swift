public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleStackFrame: Hashable, Sendable, JSON.Coded {
        public var codeSnippet: Datadog.IssueSampleCodeSnippet?
        public var gitFileLocation: Datadog.IssueSampleGitFileLocation?
        public var text: String?

        public init(codeSnippet: Datadog.IssueSampleCodeSnippet? = nil, gitFileLocation: Datadog.IssueSampleGitFileLocation? = nil, text: String? = nil) {
            self.codeSnippet = codeSnippet
            self.gitFileLocation = gitFileLocation
            self.text = text
        }
    }
}
