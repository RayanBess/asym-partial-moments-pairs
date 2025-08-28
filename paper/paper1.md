# Literature Review Table

| Pillar                            | Paper                                                                 | Contribution / Method                                                                 | Relevance / Notes                                                                                      |
|-----------------------------------|-----------------------------------------------------------------------|---------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------|
|
| **Recent Pairs Trading**          | Pairs trading in cryptocurrency markets: A comparative study of statistical approaches (2022) | Compares six statistical approaches for selecting trading pairs: Cointegration, Correlation, Distance, Fluctuation Behaviour, Hurst Exponent, and Stochastic Differential Residual; Distance method performs well across frequencies. | Provides a comprehensive comparison of statistical methods for pair selection in cryptocurrency markets. |
    

Notes: 
Pairs trading reasearch in crypto currency is limited and promariily based on traditional methods

6 approaches for selecting pairs: 
1. Conintegration
2. Correlation 
3. Distance
4. Fluctuation behaviour
5. Hurst exponent
6. Stochastic differential residual

pairs trading is a risk neutral approach that is independent of market movements

relies on the mean veverting nature of the price spreads of trading pairs

there has been limited research in its applications in cryptocurrency markets/

Empirical studies on cryptocurrency markets reveal apporximately 77% utilise dilay data, while 12% resort to intraday data. Which leads them to the conclusion that the intraday timeframe is overlooked and therefore should be looked into more in their paper.

**lit review**
Distance approach is the earliest approach of pairs trading (Gatev et al 2006)
They used euclidean distance metric to calculate the distance between pair is stocks. however the strategy does not account for ecnomics factors 💡this may be very important to factor into my strategies research or at least as a limited factor.

Do and Faff(2010) analysed this downward trrend and proposed an optimised strategy by includeing 2 main factors: the homgeneity of the industry that the pairs were in and the frequency of hisotrical reversals in the price spread.


Cointegraion - framework introduced by Vidyamurthy (2004), then Jacobs and Weber (2015) conducted a large scale empirical study and found that pairs trading strats can generate profits on verious markets but it depends on time frames [💡so perhaps we could also look at whether our strategy differs across timeframes.], they also found that cointegration was prone to structural breaks which affect the underlying relationship, so there is a danger of this.
[💡directional partial moments approach could be more robust to regime changes, because it measures state-dependent convergence/divergence instead of assuming a single long-run equilibrium.] 


Clegg and Krauss (2018) looked to improve this problem by introducing partial cointegration methodsm which incorporates random walk and a mean revertig component into the cointegrating residual.

Huck and afawuno(2015) compared distance, stationarity and cointegration and found cointegration to be the method that provided superior performance.

[💡For correlation analysis, the research does not seem compelling to me] 'their reliance on linear relationships may limit their effectiveness in more complex market conditions

Ramos-Requena et al. (2017) were one of the first to apply the Hurst exponent method - it incorporates cointegration and mean reversion concepts to determine the optimal pairs - in their study they found that it outperformed methods like distance and correlation strategies.


Stochastic differential residual is a new and promising approach - [💡I think that this approach lacks the backing to be able to make anything meaningful from this]

"Generally there is still continual interest in pairs trading as a strategy for generating alpha in the financial markets, and researchers are exploring new ways to optimise and improve these strategies using modern techiques and real-world consideration" [💡This paper was written in 2023 and gives further reassurance that this is an area that still posses some promise]


Studies about pairs trading in crypto markets: 
Fil and Kristoufek (2020) using distand and cointegration methos to evaluate 26 highly correlated cryptocurrencies on binance arcorss 5min, 1hr and daily - they also accounted for transaction costs and execution windows as crucial factors. - They show trading on high frequency pairs indicated much higher yield while daily data did not exhibit mean reverting behaviour. The distance method demonstrated the highed monthly return at the 5 min frequency, with an impressing monthly return of 11.61%.

Nair(2021) used distance, correlation, cointegration and sdr approach on 4 cryptocurrenceis, BTC, LTC, ETH and NEO.
The finding indicated that the long short strategy of pairs trading generally outperforms the traditional buy-hold strategy across most market conditions. [💡this shows that there is already some existing promise in the space for using long short strategies which is reassuring]

Tadi and Kortchemski (2021) using cointegration with 3 test, EG, johansen teest and Kapentanios-Snell-Shin (KSS) test, and ran a pairs strategy on the 1 minute time frame, and found that selecting the right pairs singificantly impacted the perfomrance of the trading results [💡This is important to know as the selection criteria that we use with the direction partial moments approach is completely different to how cointegration and correlation would select them]

The crypto currency research of pairs trading is 'dearth', [💡indicating that there is a lot to expore the that it is not oversaturated as I see it]

They mention that very little attention has been placed on alternative statistical methods, such as fluctuation, SDR and Hurst exponent in crypto.

They will then look into which statistical methods are the best fit for the market.

**Research process**
The preprocess the data from binance, then they use the 6 different approaches in order to choose optimal trading pairs.
Then the trade those pairs using a later defined trading strategy [💡this is very useful as we will replicate a very similar process just with our direction partial moments strategy implemented]

fluctuation behaviours is used as a measure - this entails identifying pairs exhibiting repid mean reversion and volatility, volatility is employed using the standard deviation of the spread and speed of mean reversion is measured by the number of 0 crossings.
pairs with the highest of both values are assigned the highest ranks and the pairs with the highest ranks are selected for the trading stage.

Hurst exponent - $$\frac{R_t}{S_t} = C * t^H$$
where R_t is the rangs series of cumulative t deviations form the mean.
s_t is the standard deviation series
C is a constand
t is the tiem spance of the observation
H is the hurst exponent value.

H takes a value between 0 and 1, 0.5 indicates brownian motion (randomness), 0.5-1 indicate momentum or persistent behaviour which implies a trending market, alternatively 0-0.5 indicate mean reverting characteristics. 

The lower the Hurst exponent, then the higher the rank and the more likely that it is to get selected.

SDR - utilised CAPM and APT to define the residual spread function G.
$$G_t = G(P^1_t, P^2_t, U_t) = R^1_t - R_t^2 - \Gamma_{r_t^m}$$

where R^1_t and R^2_t are the expected return on the assest 1 and asset 2 respectively.

$\Gamma$ is the vector of exposure differenctials or the sensitivity of the asset price to macroecnomic factors.

$r_m$ is the risk premiums

So if the $G_t$ values of a pairs is sufficiently high, it may be picked for trading.


**Trading strategy**

It is a simple use of bollinger bands where the upper and lower bands are the 5 data SMA +2SD and -2SD respectively

In the event that the spread passes the upper limit then we short the crypto A and long the crypto B, confversely if the spread is lower than the lower limit, we adopt a long position for A and a short for B, the position is closed when the dpeasd value returns to the SMA values at a certain point in time or it is closed when the position is held for a certain amount of time.

[💡This is a simple strategy which essentially allows you to trade based on the mean revertin characteristics, which works as a strategy to exploit the previously selected pairs, in our application however, the would need to be separated logc for what to do when A is going up/down versus when B is going up/down and we could use the confidence levels that we have in this outcome to trade or not based on CUPM and DLPM]


They selected from a pool of 311 valid cryptocurrencies and retained the top 10% of them with the highest trading volume to ensure adequate liquidity. The remaining 30 proceeded to the backtest (trading) period. 

there were 425 possible pair compinations.

This study uses Bitcoin as the price benchmark for the crypto markets.

selling fees = 0.04%, and all transactions are placed as a taker who places an order at the market price [💡This pretty closely mirrors the real environments]

So the distance, cointegration and Hurst exponent perform the best, table show below.


![Dashboard Screenshot](pairs_results.png)