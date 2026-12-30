#if HTTPClient
    import Byte
    import Datadog
    import Datadog_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Datadog Client Tests` {}

    extension `Datadog Client Tests` {
        static func answering(
            _ body: String,
            status: HTTP.Status = .ok,
            _ note: @escaping @Sendable (HTTP.Router.Request) -> Void
        ) -> HTTP.Client {
            HTTP.Client.answered { request in
                note(request)
                return HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static let key = "DD-API-KEY"
        static let application = "DD-APPLICATION-KEY"

        @Test(arguments: ["datadoghq.com", "us3.datadoghq.com", "datadoghq.eu"])
        func `logs go to the intake of the client's own site, with their method, address, keys and body`(site: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = Self.answering("{}", status: .accepted) { request in asked.withLock { $0.append(request) } }
            let client = Datadog.client(
                key: try Datadog.Key("invented"),
                application: try Datadog.Key.Application("made-up"),
                origin: try IETF.RFC.`3986`.URI(Datadog.origin(site: site)),
                over: network
            )

            _ = try await Datadog.Path(Datadog.API(over: client)).v2.logs.create(
                .init(),
                .init(),
                [
                    .init(message: "Hello", ddsource: "nginx", ddtags: "env:staging", hostname: "i-012345678", service: "payment")
                ]
            )

            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://http-intake.logs.\(site)/api/v2/logs")
            #expect(request.headers[.init(unchecked: Self.key)].map(\.text) == ["invented"])
            #expect(request.headers[.init(unchecked: Self.application)].map(\.text) == ["made-up"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"[{"message":"Hello","ddsource":"nginx","ddtags":"env:staging","hostname":"i-012345678","service":"payment"}]"#
            )
        }

        @Test
        func `an access token signs a call, and the keys stay away`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = Self.answering(#"{"data":[]}"#) { request in asked.withLock { $0.append(request) } }
            let client = try Datadog.client(access: try IETF.RFC.`6750`.Bearer(token: "invented"), over: network)

            _ = try await Datadog.Path(Datadog.API(over: client)).v2.team.list(pageSize: 5, filterKeyword: "core")

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.datadoghq.com/api/v2/team?page%5Bsize%5D=5&filter%5Bkeyword%5D=core")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.init(unchecked: Self.key)].isEmpty)
        }
    }
#endif
