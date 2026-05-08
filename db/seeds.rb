kittens = [
  { name: "Whiskers",  age: 2, cuteness: 9,  softness: 10 },
  { name: "Mittens",   age: 4, cuteness: 8,  softness: 9  },
  { name: "Mochi",     age: 1, cuteness: 10, softness: 10 },
  { name: "Biscuit",   age: 3, cuteness: 7,  softness: 8  },
  { name: "Pumpkin",   age: 5, cuteness: 6,  softness: 7  },
  { name: "Tofu",      age: 1, cuteness: 9,  softness: 10 },
  { name: "Shadow",    age: 7, cuteness: 5,  softness: 6  },
  { name: "Nori",      age: 2, cuteness: 8,  softness: 9  },
  { name: "Peanut",    age: 6, cuteness: 7,  softness: 7  },
  { name: "Marshmallow", age: 1, cuteness: 10, softness: 10 }
]

kittens.each do |attrs|
  Kitten.find_or_create_by!(name: attrs[:name]) do |k|
    k.assign_attributes(attrs)
  end
end

puts "Seeded #{Kitten.count} kittens."
