This dataset covers all the Seasons of PSL, as this dataset comes with some unavailable data like runs for a specific batter in a match, wickets of a bowler in a match, total runs of a team but still it is the best material to practice

As this data was already cleaned for most of the part so I tried EDA here

I explored the following aspects of the PSL dataset:

## Database Setup
- Created a copy table `psl_complete_data2` from the original dataset for safe analysis

## Venue Analysis
- **All venues**: Extracted all unique venues used across PSL seasons
- **Venues per season**: Analyzed venue distribution for specific seasons (e.g., 2020)
- **Matches in specific venues**: Detailed match analysis for venues like Dubai

## Player Analysis
- **Total batters**: Counted all unique batters who participated in PSL
- **Total bowlers**: Counted all unique bowlers who participated in PSL
- **Player of the Match (POTM)**: Counted all unique players who won POTM awards
- **Head-to-head analysis**: Analyzed specific player matchups (e.g., Mohammad Amir vs Babar Azam)
- **POTM rankings**: Created comprehensive ranking system for players with most POTM awards using window functions

## Match Analysis
- **Complete match listings**: Extracted every single match with detailed information
- **Match types**: Analyzed non-regular matches (playoffs, finals, etc.)
- **Final matches**: Specific analysis of all PSL final matches
- **Season-specific matches**: Detailed analysis of matches from specific seasons (e.g., 2016)
- **Matches per season**: Counted total matches played in each PSL season

## Performance Analysis
- **Player-specific match tracking**: Tracked all matches where specific players won POTM (e.g., Saim)
- **Win patterns**: Analyzed matches won by defending targets (runs) vs chasing targets (wickets)
- **Match outcomes**: Categorized wins by runs vs wickets to understand team strategies

## Key Insights Explored
1. **Tournament Structure**: Understanding the evolution of PSL across seasons
2. **Player Performance**: Identifying top performers and their consistency
3. **Venue Impact**: How different venues affect match outcomes
4. **Team Strategies**: Analysis of batting first vs chasing patterns
5. **Seasonal Trends**: How the tournament has evolved over the years

## Technical Analysis Methods Used
- **Window Functions**: ROW_NUMBER() and RANK() for ranking and ordering
- **CTEs (Common Table Expressions)**: For complex aggregations like POTM counts
- **String Functions**: LIKE operators for pattern matching
- **Group By Operations**: For aggregating data by various dimensions
- **Conditional Filtering**: Multiple WHERE clauses for specific analysis scenarios

## Data Quality Notes
- Dataset covers all seasons (2016-2025)
- Data is generally clean and ready for analysis
- Inning-based filtering used to avoid duplicate match entries 