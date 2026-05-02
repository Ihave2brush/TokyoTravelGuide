//
//  TripDay.swift
//  TokyoTravelGuide
//

import Foundation

enum SpotType {
    case transport, train, hotel, restaurant, shopping, attraction
    
    var iconName: String {
        switch self {
        case .transport: return "airplane"
        case .train: return "tram.fill"
        case .hotel: return "bed.double.fill"
        case .restaurant: return "fork.knife"
        case .shopping: return "bag.fill"
        case .attraction: return "camera.fill"
        }
    }
}

struct Spot: Identifiable {
    let id = UUID()
    let time: String
    let name: String
    let type: SpotType
    let imageName: String? // 新增：景點照片名稱
}

struct TripDay: Identifiable {
    let id = UUID()
    let day: String
    let date: String
    let location: String
    let theme: String // 可保留作為標題
    let mapImageName: String?
    let spots: [Spot]
    let summary: String
    let url: String
}

let itineraryData: [TripDay] = [
    TripDay(
        day: "Day 1",
        date: "07/31 星期四",
        location: "淺草",
        theme: "淺草下町風情巡禮",
        mapImageName: "Day1",
        spots: [
            Spot(time: "08:00", name: "成田國際機場", type: .transport, imageName: nil),
            Spot(time: "10:39", name: "ONE@東京 (Check-in)", type: .hotel, imageName: nil),
            Spot(time: "10:59", name: "cafe cocona", type: .restaurant, imageName: nil),
            Spot(time: "11:59", name: "Café&Meal MUJI", type: .restaurant, imageName: nil),
            Spot(time: "18:01", name: "尾張屋 雷門店", type: .restaurant, imageName: "尾張屋"),
            Spot(time: "19:03", name: "淺草寺 雷門", type: .attraction, imageName: nil),
            Spot(time: "22:24", name: "ONE@東京", type: .hotel, imageName: nil)
        ],
        summary: "抵達東京，入住 ONE@東京，前往淺草雷門與淺草寺參拜。",
        url: "https://zh.wikipedia.org/wiki/淺草寺"
    ),
    TripDay(
        day: "Day 2",
        date: "08/01 星期五",
        location: "新宿、晴空塔",
        theme: "時尚都市與晴空視野",
        mapImageName: "Day2",
        spots: [
            Spot(time: "08:38", name: "ENRICH", type: .restaurant, imageName: nil),
            Spot(time: "09:52", name: "淺草寺 雷門", type: .attraction, imageName: nil),
            Spot(time: "10:56", name: "淺草地下商店街", type: .shopping, imageName: nil),
            Spot(time: "12:32", name: "新宿", type: .attraction, imageName: nil),
            Spot(time: "13:35", name: "AFURI 新宿", type: .restaurant, imageName: "AFURI"),
            Spot(time: "16:19", name: "東京晴空塔", type: .attraction, imageName: "晴空塔")
        ],
        summary: "造訪淺草地下街，下午前往新宿逛街並品嚐 AFURI 拉麵，晚上登上晴空塔。",
        url: "https://zh.wikipedia.org/wiki/東京晴空塔"
    ),
    TripDay(
        day: "Day 3",
        date: "08/02 星期六",
        location: "秋葉原、日本橋",
        theme: "次文化與河畔漫步",
        mapImageName: "Day3",
        spots: [
            Spot(time: "10:53", name: "秋葉原扭蛋會館", type: .attraction, imageName: nil),
            Spot(time: "12:07", name: "佳照庵", type: .restaurant, imageName: nil),
            Spot(time: "13:23", name: "BIC CAMERA 秋葉原店", type: .shopping, imageName: nil),
            Spot(time: "14:42", name: "東京濱町飯店", type: .hotel, imageName: nil),
            Spot(time: "16:57", name: "江戶川河川敷綠地", type: .attraction, imageName: nil),
            Spot(time: "17:57", name: "Peacock Store", type: .shopping, imageName: nil)
        ],
        summary: "前往秋葉原體驗扭蛋與電器街，入住濱町飯店，晚上造訪江戶川河川敷。",
        url: "https://zh.wikipedia.org/wiki/秋葉原"
    ),
    TripDay(
        day: "Day 4",
        date: "08/03 星期日",
        location: "築地、表參道、teamLab",
        theme: "藝術與海鮮饗宴",
        mapImageName: "Day4",
        spots: [
            Spot(time: "09:35", name: "築地場外市場", type: .attraction, imageName: nil),
            Spot(time: "12:00", name: "大和壽司", type: .restaurant, imageName: nil),
            Spot(time: "13:12", name: "teamLab Planets", type: .attraction, imageName: "TeamLab"),
            Spot(time: "15:42", name: "表參道Hills", type: .shopping, imageName: nil),
            Spot(time: "19:02", name: "Brown Rice Tokyo", type: .restaurant, imageName: nil),
            Spot(time: "21:02", name: "Tokyu Plaza Shibuya", type: .shopping, imageName: "澀谷"),
            Spot(time: "22:14", name: "宮下公園", type: .attraction, imageName: "宮下公園")
        ],
        summary: "早上到築地場外市場品嚐海鮮，接著前往 teamLab 體驗沉浸式藝術，下午在表參道與原宿逛街。",
        url: "https://www.teamlab.art/zh-hant/e/planets/"
    ),
    TripDay(
        day: "Day 5",
        date: "08/04 星期一",
        location: "銀座、東京車站",
        theme: "高雅銀座與交通樞紐",
        mapImageName: "Day5",
        spots: [
            Spot(time: "10:00", name: "iki Espresso", type: .restaurant, imageName: nil),
            Spot(time: "12:00", name: "牛たんの檸檬", type: .restaurant, imageName: "牛舌檸檬"),
            Spot(time: "13:05", name: "Ginza Sony Park", type: .attraction, imageName: nil),
            Spot(time: "14:10", name: "Uniqlo 銀座店", type: .shopping, imageName: nil),
            Spot(time: "15:10", name: "東京車站廣場", type: .attraction, imageName: "東京車站"),
            Spot(time: "16:17", name: "東京站一番街", type: .shopping, imageName: nil)
        ],
        summary: "在銀座品嚐牛舌與咖啡，下午在東京車站周邊及一番街逛街。",
        url: "https://zh.wikipedia.org/wiki/東京站一番街"
    ),
    TripDay(
        day: "Day 6",
        date: "08/05 星期二",
        location: "鎌倉、由比濱",
        theme: "湘南海岸江之電之旅",
        mapImageName: "Day6",
        spots: [
            Spot(time: "09:00", name: "江之島電鐵鎌倉站", type: .train, imageName: nil),
            Spot(time: "10:05", name: "27 COFFEE ROASTERS", type: .restaurant, imageName: "Coffee Roaster"),
            Spot(time: "12:07", name: "由比濱公園", type: .attraction, imageName: "鎌倉 海濱公園"),
            Spot(time: "13:07", name: "七里濱海灘", type: .attraction, imageName: nil),
            Spot(time: "14:07", name: "yellow 七里ヶ浜", type: .restaurant, imageName: "yellow")
        ],
        summary: "搭乘江之電遊覽鎌庫，前往由比濱公園與七里濱海灘享受海風。",
        url: "https://zh.wikipedia.org/wiki/鎌倉市"
    ),
    TripDay(
        day: "Day 7",
        date: "08/06 星期三",
        location: "江之島、麻布台",
        theme: "都會新地標與歸途",
        mapImageName: "Day7",
        spots: [
            Spot(time: "10:00", name: "海鮮 江之島小屋", type: .restaurant, imageName: nil),
            Spot(time: "12:00", name: "FANCL BROWN RICE", type: .restaurant, imageName: nil),
            Spot(time: "13:00", name: "麻布台之丘", type: .attraction, imageName: nil),
            Spot(time: "15:09", name: "東京鐵塔", type: .attraction, imageName: "東京鐵塔"),
            Spot(time: "17:09", name: "成田國際機場", type: .transport, imageName: nil)
        ],
        summary: "早上在江之島享用海鮮，下午造訪麻布台之丘與東京鐵塔，最後前往機場。",
        url: "https://zh.wikipedia.org/wiki/東京鐵塔"
    )
]
