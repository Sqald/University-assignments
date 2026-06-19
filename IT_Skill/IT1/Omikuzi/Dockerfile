# syntax=docker/dockerfile:1
FROM ubuntu:24.04
WORKDIR /Omikuzi
RUN apt update && apt install -y toilet toilet-fonts
RUN echo -e "Great Fortune! Today, the computer will smile upon you 😎\nModerate Fortune! But don't forget your nap 💤\nMinor Fortune! You might spill your coffee ☕️💦\nFortune! The coins in your purse might dance 💰💃\nLast Fortune! Someone will suddenly make you laugh😂\nBad luck… but that might actually be an opportunity🤔\nSuper-great luck! Your Wi-Fi will be blissfully stable🌐✨\nExplosive luck! Today you're legendary🦄\nLove luck UP! A cat will come purring over to you🐱💖\nWork luck… endure your boss's jokes💼😅" > omikuzi.txt
ENTRYPOINT ["/bin/bash", "-c", "shuf -n 1 omikuzi.txt | toilet -f future --gay"]