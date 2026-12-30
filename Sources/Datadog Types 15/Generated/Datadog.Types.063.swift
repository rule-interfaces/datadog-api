public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ApplicationKeyResponse: Hashable, Sendable, JSON.Coded {
        public var applicationKey: Datadog.ApplicationKey?

        public init(applicationKey: Datadog.ApplicationKey? = nil) {
            self.applicationKey = applicationKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1EventCreateResponse: Hashable, Sendable, JSON.Coded {
        public var event: Datadog.V1Event?
        public var status: String?

        public init(event: Datadog.V1Event? = nil, status: String? = nil) {
            self.event = event
            self.status = status
        }
    }
}
