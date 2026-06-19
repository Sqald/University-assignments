# syntax=docker/dockerfile:1
FROM alpine:3
WORKDIR /app
RUN apk add --no-cache ruby
RUN cat << 'EOF' > /rps.rb
while true
    puts "グー、チョキ、パーどれかを出してください"
    hand=gets.chomp
    hand_array=["グー","チョキ","パー"]
    enehand=hand_array[rand(3)]
    puts "相手:#{enehand}"
    if hand=="グー"
        if enehand=="グー"
            puts "あいこ"
        elsif enehand=="チョキ"
            puts "勝ち"
            break
        else
            puts "負け"
            break
        end
    elsif hand=="チョキ"
        if enehand=="グー"
            puts "負け"
            break
        elsif enehand=="チョキ"
            puts "あいこ"
        else
            puts "勝ち"
            break
        end
    elsif hand=="パー"
        if enehand=="グー"
            puts "勝ち"
            break
        elsif enehand=="チョキ"
            puts "負け"
            break
        else
            puts "あいこ"
        end
    else
        puts "?"
    end
end
EOF
CMD ["ruby","/rps.rb"]