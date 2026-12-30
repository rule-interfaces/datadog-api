public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDeleteTestsResponse: Hashable, Sendable, JSON.Coded {
        public var deletedTests: [Datadog.SyntheticsDeletedTest]?

        public init(deletedTests: [Datadog.SyntheticsDeletedTest]? = nil) {
            self.deletedTests = deletedTests
        }
    }
}
