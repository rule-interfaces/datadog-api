public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsCIBatchMetadata: Hashable, Sendable, JSON.Coded {
        public var ci: Datadog.SyntheticsCIBatchMetadataCI?
        public var git: Datadog.SyntheticsCIBatchMetadataGit?

        public init(ci: Datadog.SyntheticsCIBatchMetadataCI? = nil, git: Datadog.SyntheticsCIBatchMetadataGit? = nil) {
            self.ci = ci
            self.git = git
        }
    }
}
