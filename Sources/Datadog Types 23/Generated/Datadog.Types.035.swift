public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PostmortemTemplateDataResponse]

        public init(data: [Datadog.PostmortemTemplateDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemTemplateDataResponse

        public init(data: Datadog.PostmortemTemplateDataResponse) {
            self.data = data
        }
    }
}
