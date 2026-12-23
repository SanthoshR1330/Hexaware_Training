coins=[10,5,1]
amount=30
for coin in coins:
    count=amount//coin
    amount%=coin
    print(coin,":",count)