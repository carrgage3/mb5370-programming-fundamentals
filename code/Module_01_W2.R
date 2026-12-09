#---------------------------------#
#MB5370 Techniques in Marine Science 1
#Programming Fundamentals
#< Gage Carr >

#---------------------------------#
# Workshop 02. Visualization ####

# Visualization of data and plots within R

library(ggplot2)
library(dplyr)

ggplot(data = mpg) + # Creates a coordinate system to add layers to
  geom_point(mapping = aes(x = displ, y = hwy)) # Adds a layer of points to plot (always paired with aes())

#---------------------------------#
# Template ggplot: ggplot(data = <DATA>) +
#<GEOM_FUNCTION>(mapping = aes(<MAPPINGS>))

#---------------------------------#
# Aesthetics mapping ####

# Change point colour by class
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, colour = class))

# Change point size by class
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, size = class))

# Change point transparency by class (alpha)(Consider simple numbers (Ex: 0.3))
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, alpha = class))

# Change point shape by class
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, shape = class))

# Can also set properties manualy by offering a number or a color
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, colour = "blue"))

# Change map aesthetic to something other than a variable name
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy, colour = displ < 5))

# Facet and panel plots ####

#Showing subsets of data using facets (facet_wrap())
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))+
  facet_wrap(~ class, nrow = 2)

#facet_grid()(Use ~ to separate variables)
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))+
  facet_grid(drv ~ cyl)

?facet_wrap

# Can change point objects using <GEOM> function
ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy))

# Can also change line type, much like changing colours
ggplot(data = mpg)+
  geom_smooth(mapping = aes(x = displ, y = hwy, linetype = drv))

# Using the group argument
ggplot(data = mpg)+
  geom_smooth(
    mapping = aes(x = displ, y = hwy, colour = drv),
    show.legend = FALSE,
  )

# Adding line plots to point plots
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))+
  geom_smooth(mapping = aes(x = displ, y = hwy))

# More efficient due to a lack of duplication in plotting
ggplot(data = mpg, mapping = aes(x = displ, y = hwy))+
  geom_point()+
  geom_smooth()

# Adding aesthetics
ggplot(data = mpg, mapping = aes(x = displ, y = hwy))+
  geom_point(mapping = aes(colour = class))+
  geom_smooth()

# Subcompacting data
ggplot(data = mpg, mapping = aes(x = displ, y = hwy))+
  geom_point(mapping = aes(colour = class))+
  geom_smooth(data = filter(mpg, class == "subcompact"), se = FALSE)

# Plotting statistics (Histogram)
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut))

ggplot(data = diamonds) +
  stat_count(mapping = aes(x = cut))

# Count based on identity
demo <- tribble(
  ~cut,         ~freq,
  "Fair",       1610,
  "Good",       4906,
  "Very Good",  12082,
  "Premium",    13791,
  "Ideal",      21551
)
demo

ggplot(data = demo) +
  geom_bar(mapping = aes(x = cut, y = freq), stat = "identity")

# Proportion based on identity
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, y = stat(prop), group = 1))

ggplot(data = diamonds) +
  stat_summary(
    mapping = aes(x = cut, y = depth),
    fun.min = min,
    fun.max = max,
    fun = median
  )

# Aesthetic Adjustments ####
ggplot(data = diamonds)+
  geom_bar(mapping = aes(x = cut, colour = cut))
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = cut))

# Fill by clarity
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity))

#----------------------------#
# Altering bar chart aesthetic ####
# To alter transparency (alpha)
ggplot(data=diamonds, mapping = aes(x = cut, fill = clarity)) +
  geom_bar(alpha = 1/5, position = "identity")

# To color the bar outlines with no fill color
ggplot(data = diamonds, mapping = aes(x = cut, colour = clarity)) +
  geom_bar(fill = NA, position = "identity")

# <Position = "fill"> works like stacking, but each set of stacked bars is same height
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity), position = "fill")

# Overlapping objects placed directly beside one another
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity), position = "dodge")

# <Jitter> = small amount of noise between overlapping points
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy), position = "jitter")

#----------------------------#

# New ggplot2 template ####
#ggplot(data = <DATA>) +
#  <GEOM_FUNCTION>(
#    mapping = aes(<MAPPINGS>),
#    stat = <STAT>,
#    position = <POSITION>
#  ) +
#  <FACET_FUNCTION>
