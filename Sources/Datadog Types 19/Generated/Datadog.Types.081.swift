public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StegadographyGetWidgetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.StegadographyWidget]

        public init(data: [Datadog.StegadographyWidget]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiMultistepParentTestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsApiMultistepParentTestData]?

        public init(data: [Datadog.SyntheticsApiMultistepParentTestData]? = nil) {
            self.data = data
        }
    }
}
