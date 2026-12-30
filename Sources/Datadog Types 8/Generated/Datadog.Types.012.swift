import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppSelfServiceRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        @Named("selfService")
        public var selfService: Bool

        public init(selfService: Bool) {
            self.selfService = selfService
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppTagsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var tags: [String]

        public init(tags: [String]) {
            self.tags = tags
        }
    }
}
