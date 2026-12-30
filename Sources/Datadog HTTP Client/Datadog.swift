#if HTTPClient
    public import Datadog
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Datadog {
        public static func client(
            key: Datadog.Key,
            application: Datadog.Key.Application? = nil,
            origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: Datadog.origin()),
            over client: HTTP.Client
        ) -> HTTP.Client {
            let signed = client.origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Datadog.Key.field, value: key.value))
            guard let application else { return signed }
            return signed.header(IETF.RFC.`9110`.Field(name: Datadog.Key.Application.field, value: application.value))
        }

        public static func client(
            access: IETF.RFC.`6750`.Bearer,
            origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: Datadog.origin()),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(access)
        }
    }
#endif
