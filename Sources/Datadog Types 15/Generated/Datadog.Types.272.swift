public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultTurnStep: Hashable, Sendable, JSON.Coded {
        public var bucketKeys: Datadog.SyntheticsTestResultBucketKeys?
        public var config: JSON?

        public init(bucketKeys: Datadog.SyntheticsTestResultBucketKeys? = nil, config: JSON? = nil) {
            self.bucketKeys = bucketKeys
            self.config = config
        }
    }
}
