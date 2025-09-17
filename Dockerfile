FROM ubuntu:22.04

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    def val(x):\n\
        s = 0\n\
        while x > 0:\n\
            d = x % 10\n\
            x //= 10\n\
            s += d * d\n\
        return s\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        n = val(n)\n\
    return n == 1\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]