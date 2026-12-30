public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogsListServicesResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var label: String?

        public init(id: String? = nil, label: String? = nil) {
            self.id = id
            self.label = label
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationValidationResponse: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?

        public init(valid: Bool? = nil) {
            self.valid = valid
        }
    }
}
