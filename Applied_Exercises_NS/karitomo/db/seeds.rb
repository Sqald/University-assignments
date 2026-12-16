# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
@comment = ["あなたの「ちょっと誰かに話したい」を全力で受け止めます！
はじめまして！数ある中から見つけていただきありがとうございます。
普段から友人には「話しやすい」「一緒にいると落ち着く」と言われることが多いです。
「仕事の愚痴を吐き出したい」「誰にも言えない悩みを相談したい」「ただ無言でカフェで読書をしたい」など、あなたのペースに合わせて寄り添います。
【得意なこと】 傾聴、カフェ巡り、散歩、心理学の知識あり
【メッセージ】 無理に盛り上げる必要はありません。あなたの今の気分を大切にします。お仕事終わりの1時間からでも、お気軽にお声がけくださいね。",
"イベント・お出かけ・写真撮影、何でも全力で楽しみます！
フットワークの軽さと、元気な笑顔が取り柄です！
ライブや遊園地、食べ歩きなど「一人で行くのはちょっと勇気がいるけれど、誰かと共有したい」という時、ぜひ私をレンタルしてください。
スマホでの写真撮影も得意なので、素敵な思い出作りをお手伝いします！
【得意なこと】 遊園地同行、ライブ参戦、観光案内、写真撮影
【メッセージ】 「初対面で緊張する…」という方もご安心ください！すぐに打ち解けられる性格です。最高に楽しい1時間にしましょう！",
"あなたの「困った」を解決！パソコン操作からお買い物同行まで。
私の時間を使って、あなたの日常を少しだけ便利にしませんか？
事務職の経験があるのでPC操作のレクチャーや、ファッションが好きなので服のコーディネート提案なども可能です。
もちろん、家具の組み立てや引っ越しの荷解きといった作業のサポートもお任せください。
【得意なこと】 PC操作、ファッション相談、軽作業、効率的な買い物
【メッセージ】 「こんなこと頼んでもいいのかな？」という内容でもまずはメッセージをください。誠心誠意サポートさせていただきます！",
"まるで「昔からの友人」のような安心感。気軽にご飯行きましょう！
特別なことはできませんが、飾らない自然体な雰囲気で接します。
ランチのお供や、映画の感想戦、新しくできたお店への突撃など、気を使わない友人ポジションとして呼んでください。
「今日ちょうど時間が空いたから」といった当日のご相談も大歓迎です！
【得意なこと】 食べ歩き、映画鑑賞、ウィンドウショッピング、雑談
【メッセージ】 肩肘張らず、リラックスした時間を過ごしましょう。お会いできるのを楽しみにしています！"
]

if ENV["SEEDS"] 
    Admin.create(
        name: "admin",
        password: "admin",
        password_confirmation: "admin"
    )

    @pref = ["茨城", "栃木", "群馬", "埼玉", "千葉", "東京", "神奈川"]

    @pref.each do | p |
        Region.create(prefecture: p)
    end

    (0..6).each do | weekday |
        (0..24).each do | times |
        FreeDate.create(free_hour: "#{times}:00", weekday: weekday)
        end
    end

    @tag_talk = Tag.create(tag: "お話聞きます。")
    @tag_ikemen = Tag.create(tag: "イケメン")
    @tag_low_price = Tag.create(tag: "お値段控えめ")

    @hanako = Member.create(
        name: "ハナコ",
        email: "hanako@example.com",
        password: "password",
        password_confirmation: "password",
        sex: 2,                  # 2: 女性と仮定
        birthday: Date.new(1995, 5, 5),
        price: 0,                # 一般会員だがNot Null制約のため0を設定
        special_member: false,
        is_banned: false,
        comment: "一般会員です。よろしくお願いします。"
    )

    @taro = Member.create(
        name: "いとうたろう",
        email: "itou_taro@example.com",
        password: "password",
        password_confirmation: "password",
        sex: 1,                  # 1: 男性と仮定
        birthday: Date.new(1990, 1, 1),
        price: 500,
        special_member: true,
        is_banned: false,
        comment: "気軽にレンタルしてください。"
    )

    @taro.profile_picture.attach(io: File.open(Rails.root.join(__dir__, "noname.png")), filename: "noname.png")

    res = Reservation.create(
      status: 1,
      meeting_at: Time.new(2030,1,1,0,0,0),
      hours: 1,
      comment: "よろしくお願いします！",
      member: @hanako,
      rent: @taro
    )

    Chat.create(
      content: "よろしくお願いします。集合場所は横浜駅前でいいですか？",
      member: @hanako,
      reservation: res
    )
    Chat.create(
      content: "よろしくお願いします。はい、そこで大丈夫です。",
      member: @taro,
      reservation: res
    )
    Chat.create(
      content: "では、当日もよろしくお願いします。",
      member: @hanako,
      reservation: res
    )

    (0...res.hours).each do | time |
      ReservedDate.create(
        member: @taro,
        reservation: res,
        date: Time.new(2030,1,1,0,0,0) + time.hours
      )
    end

    res = Reservation.new(
          status: 4,
          meeting_at: (Time.current - 4.days + 4.hours).change(min: 0, sec: 0),
          hours: 4,
          comment: "よろしくお願いします！",
          member: @hanako,
          rent: @taro
        )
    res.save(validate: false)
    (0...4).each do | time |
      rd = ReservedDate.new(
        member: @taro,
        reservation: res,
        date: (Time.current - 4.days + 4.hours).change(min: 0, sec: 0) + time.hours
      )
      rd.save(validate: false)
    end

    @taro.tags << @tag_talk
    @taro.tags << @tag_low_price
    @taro.regions << Region.find_by(prefecture: "神奈川")
    @taro.regions << Region.find_by(prefecture: "東京")

    (0..6).each do | days |
      (6..22).each do | hours |
        @taro.free_dates << FreeDate.find_by(free_hour: "#{hours}:00", weekday: days)
      end
    end

    if ENV["DEVELOPS"]
        (2..5).each do | hour |
          res = Reservation.create(
            status: 0,
            meeting_at: (Time.current + hour.days + hour.hours).change(min: 0, sec: 0),
            hours: hour,
            comment: "よろしくお願いします！",
            member: @hanako,
            rent: @taro
          )
          (0...hour).each do | time |
            ReservedDate.create(
              member: @taro,
              reservation: res,
              date: (Time.current + hour.days + hour.hours).change(min: 0, sec: 0) + time.hours
            )
          end
        end

        hour = 2
        res = Reservation.new(
          status: 4,
          meeting_at: (Time.current - hour.days + hour.hours).change(min: 0, sec: 0),
          hours: hour,
          comment: "よろしくお願いします！",
          member: @hanako,
          rent: @taro
        )
        res.save(validate: false)
        (0...hour).each do | time |
          rd = ReservedDate.new(
            member: @taro,
            reservation: res,
            date: (Time.current + hour.days + hour.hours).change(min: 0, sec: 0) + time.hours
          )
          rd.save(validate: false)
        end
        Review.create(
          reservation: res,
          member: @hanako,
          stars: 5,
          comment: "とても楽しかったです。また予約させていただきます！"
        )

        (0..20).each do | m |
            @special = Member.create(
                name: "特別会員#{m}郎",
                email: "special#{m}@example.com",
                password: "password",
                password_confirmation: "password",
                sex: m % 3 + 1,
                birthday: Date.new(1990, 1, 1),
                price: 1000 + m,
                special_member: true,
                is_banned: false,
                comment: @comment[m % 4] + "#{m}"
            )
            @special.tags << @tag_talk
            @special.regions << Region.find_by(prefecture: "神奈川")
            @special.free_dates << FreeDate.all
            @special.profile_picture.attach(io: File.open(Rails.root.join(__dir__, "noname.png")), filename: "noname.png")
            @special.save

            @normal = Member.create(
                name: "一般会員#{m}郎",
                email: "normal#{m}@example.com",
                password: "password",
                password_confirmation: "password",
                sex: m % 3 + 1,
                birthday: Date.new(1990, 1, 1),
                price: 1000 + m,
                special_member: false,
                is_banned: false,
                comment: "一般会員です。#{m}"
            )
        end
        @normal = Member.find_by(name: "一般会員1郎")
        (1..10).each do | i |
            BlockedMember.create(
                member: Member.find_by(name: "特別会員#{i}郎"),
                blocked: @normal
            )
        end
    end
end