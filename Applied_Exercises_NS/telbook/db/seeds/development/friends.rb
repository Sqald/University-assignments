if ENV["SEEDS"]
  fnames = ["佐藤", "鈴木", "高橋", "田中"]
  gname = ["太郎", "次郎", "花子"]
  0.upto(29) do | idx |
    @friend = Friend.create(
      name: "#{fnames[idx % 4]} #{gname[idx % 3]}_#{idx / 12}",
    )
    if idx / 12 == 0
      Telephone.create(
        number: "123456789-#{idx}",
        mobile: false,
        friend: @friend
      )
      Telephone.create(
        number: "0123456789-#{idx}",
        mobile: true,
        friend: @friend
      )
    end
  end
end