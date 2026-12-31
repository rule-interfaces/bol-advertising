#if HTTPClient
    import Bol_Advertising
    import Bol_Advertising_HTTP_Client
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Testing
    import Time

    @Suite struct `Bol.Advertising.Client Tests` {}

    extension `Bol.Advertising.Client Tests` {
        actor Desk {
            private(set) var tokens = 0
            private(set) var asked: [(address: Swift.String, authorization: [Swift.String], accept: [Swift.String], body: Swift.String)] = []

            func answer(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
                let address = request.target.reference ?? ""
                let body = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                asked.append((address, request.headers[.authorization].map(\.text), request.headers[.accept].map(\.text), body))
                var reply = "{}"
                if address.hasPrefix("https://login.bol.com/token") {
                    tokens += 1
                    reply = #"{"access_token":"token\#(tokens)","token_type":"Bearer","expires_in":299,"scope":"advertiser"}"#
                }
                return .init(status: .ok, content: reply.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func client(_ desk: Desk) throws -> Bol.Advertising.Path {
            let network = HTTP.Client.answered { request in await desk.answer(request) }
            let login = try Bol.OAuth(
                as: try .init("client"),
                secret: OAuth.Hidden(try .init("secret")),
                over: network,
                wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            )
            return Bol.Advertising.Path(Bol.Advertising.API(over: login.client(at: Bol.Advertising.origin)))
        }

        @Test
        func `one call of each description goes to bol's host and the path its server states`() async throws {
            let desk = Desk()
            let api = try Self.client(desk)

            do {
                _ = try await api.campaigns.list()
            } catch {}
            do {
                _ = try await api.budgetSettings.get()
            } catch {}
            do {
                _ = try await api.performance.advertiser.get(periodStartDate: .init(text: "2026-12-01"), periodEndDate: .init(text: "2026-12-07"))
            } catch {}
            do {
                _ = try await api.insights.searchTerms.get(searchTerms: ["led"])
            } catch {}
            do {
                _ = try await api.bulkReport("57089").get()
            } catch {}

            let calls = await desk.asked.filter { !$0.address.hasPrefix("https://login.bol.com/") }
            #expect(
                calls.map(\.address) == [
                    "https://api.bol.com/advertiser/sponsored-products/campaign-management/campaigns/list",
                    "https://api.bol.com/advertiser/sponsored-products/budget-management/budget-settings",
                    "https://api.bol.com/advertiser/sponsored-products/reporting/performance/advertiser?period-start-date=2026-12-01&period-end-date=2026-12-07",
                    "https://api.bol.com/advertiser/sponsored-products/insights/search-terms",
                    "https://api.bol.com/advertiser/reporting/bulk-reports/57089",
                ]
            )
            #expect(calls.allSatisfy { $0.authorization == ["Bearer token1"] })
            #expect(calls.last?.accept == ["application/vnd.advertiser.v11+json"])
        }

        @Test
        func `calls that wait together ask for one token`() async throws {
            let desk = Desk()
            let api = try Self.client(desk)

            await withTaskGroup(of: Void.self) { group in
                for _ in 0..<8 {
                    group.addTask {
                        do {
                            _ = try await api.budgetSettings.get()
                        } catch {}
                    }
                }
            }

            #expect(await desk.tokens == 1)
            let token = await desk.asked.filter { $0.address.hasPrefix("https://login.bol.com/token") }
            #expect(token.first?.body == "grant_type=client_credentials")
            #expect(token.first?.authorization == ["Basic Y2xpZW50OnNlY3JldA=="])
        }
    }
#endif
