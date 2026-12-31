#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog
    import Datadog_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with keys or an access token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let key = try Datadog.Key("invented")
            let application = try Datadog.Key.Application("invented")
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.datadoghq.com")
            Self.record("Datadog.client(key:application:origin:over:)", expected: 15) {
                Benchmark.consume(Datadog.client(key: key, application: application, origin: origin, over: network))
            }
            Self.record("Datadog.client(access:origin:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Datadog.client(access: access, origin: origin, over: network))
                } catch {}
            }
        }
    }
#endif
