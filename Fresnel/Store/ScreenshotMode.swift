#if DEBUG && ATELIER_SCREENSHOTS && targetEnvironment(simulator)
import Foundation

enum ScreenshotMode {
    static let reference = Date(timeIntervalSince1970: 1790988000)

    static func text(_ english: String, _ japanese: String) -> String {
        Locale.preferredLanguages.first?.hasPrefix("ja") == true ? japanese : english
    }

    static let services: [Service] = {
        var entries: [(String, String, Category, UInt32, String)] = [
            ("Club Cloud", "部活クラウド", .cloud, 0x2174D5, "cloud.fill"),
            ("Schale Post", "シャーレ便", .work, 0x28A79C, "paperplane.fill"),
            ("Trinity Books", "トリニティ文庫", .lifestyle, 0xEC922D, "books.vertical.fill"),
            ("Abydos Rail", "アビドス鉄道", .lifestyle, 0xEF6463, "tram.fill"),
            ("Game Lab", "ゲーム開発部", .developer, 0x7656D9, "gamecontroller.fill"),
            ("Kronos News", "クロノス通信", .media, 0x2F405F, "newspaper.fill"),
            ("Seminar Pay", "セミナーペイ", .payments, 0x399864, "creditcard.fill"),
            ("Tea Room", "お茶会トーク", .social, 0xCD5783, "cup.and.saucer.fill"),
            ("Veritas", "ヴェリタス", .developer, 0x1689AA, "terminal.fill"),
            ("Night Radio", "放課後ラジオ", .media, 0x78448A, "radio.fill"),
            ("Festival Map", "お祭りマップ", .lifestyle, 0xBB6542, "map.fill"),
            ("Music Club", "軽音楽部", .media, 0x535ED4, "music.note"),
            ("Millennium", "ミレニアム", .platforms, 0x2794B3, "atom"),
            ("Lunch Club", "給食部", .lifestyle, 0xE96046, "fork.knife"),
            ("Art Room", "美術部", .work, 0x986CBD, "paintpalette.fill"),
            ("Field Notes", "観察記録", .work, 0x42895B, "leaf.fill"),
            ("Orbit", "天文部", .cloud, 0x41567A, "moon.stars.fill"),
            ("Library", "図書委員会", .lifestyle, 0xAC7757, "book.fill"),
            ("Greenhouse", "園芸部", .lifestyle, 0x529668, "tree.fill"),
            ("Racing Club", "競技部", .media, 0xD7852C, "flag.checkered")
        ]
        if UserDefaults.standard.bool(forKey: "ScreenshotCatalog") {
            entries += [
                ("Trinity", "トリニティ", .platforms, 0x5987BE, "building.columns.fill"),
                ("Schale", "シャーレ", .platforms, 0x236BA1, "briefcase.fill"),
                ("Abydos", "アビドス", .platforms, 0xD58A4E, "sun.max.fill"),
                ("Gehenna", "ゲヘナ", .platforms, 0x923E57, "flame.fill"),
                ("Hyakkiyako", "百鬼夜行", .platforms, 0xD25C87, "fan.fill"),
                ("Red Winter", "レッドウィンター", .platforms, 0x9C383A, "snowflake"),
                ("Shanhaijing", "山海経", .platforms, 0x347A63, "mountain.2.fill"),
                ("Valkyrie", "ヴァルキューレ", .platforms, 0x274B8B, "shield.fill"),
                ("Wildhunt", "美術学園", .platforms, 0x7657B0, "paintbrush.pointed.fill"),
                ("Altostratus", "高層雲", .cloud, 0x6A58BA, "cloud.moon.fill"),
                ("Cumulus", "積雲", .cloud, 0x3894C8, "cloud.sun.fill"),
                ("Lift", "リフト", .cloud, 0x5B71D2, "arrow.up.circle.fill"),
                ("Club VPN", "部室VPN", .cloud, 0x22968A, "lock.shield.fill"),
                ("Campus Wi-Fi", "学内Wi-Fi", .cloud, 0x4A65BA, "wifi"),
                ("Relay", "中継局", .cloud, 0xC66547, "antenna.radiowaves.left.and.right"),
                ("Orion", "オリオン", .cloud, 0x314272, "star.fill"),
                ("Luna Net", "月面通信", .cloud, 0x7E5DC9, "moon.fill"),
                ("Club Pages", "部活サイト", .hosting, 0xDE5568, "safari.fill"),
                ("Book Stack", "書庫", .hosting, 0xBE713B, "books.vertical.fill"),
                ("Lab Servers", "実験サーバー", .hosting, 0x178380, "server.rack"),
                ("Cafeteria", "食堂", .hosting, 0x3C78D5, "cup.and.saucer.fill"),
                ("Archive", "資料庫", .hosting, 0x3D4A7C, "archivebox.fill"),
                ("Blue Lake", "青い湖", .hosting, 0x3365D8, "drop.fill"),
                ("Launchpad", "発射台", .hosting, 0x65449B, "paperplane.fill"),
                ("Lattice", "格子", .hosting, 0xBE6683, "square.grid.3x3.fill"),
                ("Document Hub", "書類センター", .hosting, 0x39755A, "doc.fill"),
                ("Media Depot", "放送室", .hosting, 0xE68C42, "film.fill"),
                ("Robotics", "ロボット部", .developer, 0x4371BB, "cpu.fill"),
                ("Patch", "パッチ", .developer, 0xED7945, "bandage.fill"),
                ("Build Farm", "ビルド室", .developer, 0x50994E, "hammer.fill"),
                ("Circuit", "回路", .developer, 0x336F97, "bolt.fill"),
                ("Simulator", "シミュレータ", .developer, 0x524585, "macwindow"),
                ("Compass", "コンパス", .developer, 0x2D9080, "location.north.fill"),
                ("Debug Lab", "検証室", .developer, 0x8D467B, "ladybug.fill"),
                ("Notebook", "ノート", .ai, 0x8962BA, "book.pages.fill"),
                ("Orbit Lab", "軌道研究室", .ai, 0x205F80, "circle.dotted"),
                ("Sketch AI", "スケッチAI", .ai, 0xDA565F, "pencil.and.scribble"),
                ("Stargazer", "星読み", .ai, 0x4352AB, "sparkles"),
                ("Translation", "翻訳部", .ai, 0x328874, "character.book.closed.fill"),
                ("Librarian", "司書室", .ai, 0xBB7743, "bookmark.fill"),
                ("Tutor", "補習室", .ai, 0x8D354A, "graduationcap.fill"),
                ("Minutes", "議事録", .work, 0x347CB3, "list.clipboard.fill"),
                ("Team Board", "掲示板", .work, 0xDE8147, "rectangle.3.group.fill"),
                ("Calendar", "時間割", .work, 0xB63568, "calendar"),
                ("Classroom", "教室", .work, 0x6D65AD, "person.3.fill"),
                ("Mailroom", "郵便室", .work, 0x286C9C, "envelope.fill"),
                ("Homework", "課題", .work, 0x267856, "checklist"),
                ("Budget", "部費", .work, 0x3685A8, "chart.bar.fill"),
                ("Club Talk", "部活トーク", .social, 0xA78157, "bubble.left.and.bubble.right.fill"),
                ("Pen Pal", "文通", .social, 0x149179, "pencil.line"),
                ("Club Forum", "部室広場", .social, 0xC85536, "person.2.fill"),
                ("Hotline", "連絡網", .social, 0x385FB4, "phone.fill"),
                ("Tea Time", "おやつの時間", .social, 0xC3547A, "mug.fill"),
                ("Bulletin", "回覧板", .social, 0x9C6BB8, "newspaper.fill"),
            ]
        }
        return entries.enumerated().map { index, item in
            let domain = "club-\(index).example"
            return Service(text(item.0, item.1), item.2, domain, .statuspage(domain), item.3, glyph: item.4)
        }
    }()

    static func report(_ index: Int) -> Report {
        let topics = [
            text("Slow uploads from the club rooms", "部室からのアップロードの遅延"),
            text("Delay in delivery notices", "配達通知の遅延"),
            text("Library search is back online", "蔵書検索が復旧しました"),
            text("Timetable update complete", "時刻表の更新が完了しました"),
            text("Scheduled build server upgrade", "ビルドサーバーの定期更新"),
            text("Morning edition delivered", "朝刊の配信が完了しました"),
            text("Lunch payments restored", "昼食代の決済が復旧しました"),
            text("Chat history restored", "トーク履歴が復旧しました")
        ]
        let level: StatusLevel = index == 0 ? .minor : (index == 4 ? .maintenance : .operational)
        var report = Report(level: level, fetchedAt: reference)
        guard index < topics.count else { return report }
        let time = reference.addingTimeInterval(-Double(900 + index * 4300))
        let resolved = level == .operational
        var incident = Incident(
            id: "notice-\(index)", title: topics[index],
            stage: resolved ? text("Resolved", "解決済み") : text("In progress", "対応中"),
            detail: index == 0 ? text("The engineering club has added a second server. Files in the queue are uploading again.",
                                     "エンジニア部がサーバーを増設しました。待機中のファイルから順に転送を再開しています。") : nil,
            startedAt: time.addingTimeInterval(-1800), updatedAt: time, resolvedAt: resolved ? time : nil, level: level
        )
        if index == 4 {
            incident.detail = text(
                "The game club is upgrading its build servers before the festival. Offline play is still available.",
                "文化祭に向けて、ゲーム開発部がビルドサーバーを更新しています。オフラインでは引き続き遊べます。"
            )
        }
        if resolved { report.pastIncidents = [incident] } else { report.incidents = [incident] }
        let cloud = [
            text("File uploads", "ファイルのアップロード"), text("Shared folders", "共有フォルダ"),
            text("Search", "検索"), text("Preview", "プレビュー"), text("Sign in", "ログイン"),
            text("Permissions", "アクセス権"), text("Version history", "バージョン履歴"),
            text("Offline copies", "オフラインコピー"), text("Sync", "同期"), text("Invitations", "招待"),
            text("Notifications", "通知"), text("Backups", "バックアップ")
        ]
        let studio = [
            text("Test builds", "テストビルド"), text("Game servers", "ゲームサーバー"),
            text("Multiplayer", "マルチプレイ"), text("Leaderboards", "ランキング"), text("Match replay", "リプレイ")
        ]
        let components = index == 4 ? studio : cloud
        report.components = components.enumerated().map { position, title in
            Component(id: "component-\(position)", name: title, level: position < 2 ? level : .operational)
        }
        return report
    }
}
#endif
