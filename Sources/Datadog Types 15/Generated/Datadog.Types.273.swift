public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionDiffPatches: Hashable, Sendable, JSON.Coded {
        public var diffs: [Datadog.SyntheticsTestVersionDiffPatchDiff]?
        public var length1: Int64?
        public var length2: Int64?
        public var start1: Int64?
        public var start2: Int64?

        public init(diffs: [Datadog.SyntheticsTestVersionDiffPatchDiff]? = nil, length1: Int64? = nil, length2: Int64? = nil, start1: Int64? = nil, start2: Int64? = nil) {
            self.diffs = diffs
            self.length1 = length1
            self.length2 = length2
            self.start1 = start1
            self.start2 = start2
        }
    }
}
