def biased_random(min, max)
  seeds = []
  min.upto(max) do |number|
    number_seeds = max - number*3
    number_seeds = number_seeds < 2 ? 2 : number_seeds
    seeds << [number]*number_seeds
  end
  seeds.flatten.shuffle.sample/10.0
end