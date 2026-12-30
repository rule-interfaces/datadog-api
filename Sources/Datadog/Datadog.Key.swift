public import IETF_RFC_9110

extension Datadog {
    @frozen public struct Key: Sendable, Hashable {
        public let value: IETF.RFC.`9110`.Field.Value

        public init(_ text: String) throws(IETF.RFC.`9110`.Field.Error) {
            self.value = try IETF.RFC.`9110`.Field.Value(text)
        }
    }
}

extension Datadog.Key {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "DD-API-KEY") }
}
