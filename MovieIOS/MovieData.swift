import SwiftUI

import SwiftUI

let allMovies = [
    Movie(title: "Avengers", genre: "Action", rating: "8.5", color: .red,
          poster: "PASTE_POSTER_URL",
          description: "Earth's heroes team up to stop a huge alien attack.",
          year: "2018", duration: "2h 29m", tomato: "85%",
          longDescription: "When the Mad Titan Thanos comes to collect the Infinity Stones, the Avengers must join forces with new allies. Together they fight across Earth and space to protect half of all life in the universe.",
          cast: [
            Cast(name: "Robert Downey Jr.", photo: "https://upload.wikimedia.org/wikipedia/commons/a/a9/RobertDowneyJr-byPhilipRomano7_%28cropped%29.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original"),
            Cast(name: "Chris Evans", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFnsmiK_9Sa-OMYPWiba1X0WvYBshS9mgrwRoO2oI5SX7f35xhBX-MSIrTK87H0Owk9xOuorUO1FF6kVGmGuZEBntMV999UfLUGlwxvi4&s=10"),
            Cast(name: "Scarlett Johansson", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSC6FuUBYa7o3VrCKPHCa2QB1e8AX50Ob3bY1cp1REAOa_D95wjpuCEnN07LOktW4gyGHrtTBjpkXgRe_ob1iNIkvKsf_gUPmwbsYYzGw&s=10")
          ]),

    Movie(title: "Inception", genre: "Sci-Fi", rating: "8.8", color: .blue,
          poster: "PASTE_POSTER_URL",
          description: "A thief enters people's dreams to steal their secrets.",
          year: "2010", duration: "2h 28m", tomato: "87%",
          longDescription: "A skilled thief steals secrets by entering people's dreams. He is offered one last job: plant an idea in a target's mind. To do it, his team must go dream within a dream, where time and danger grow at every level.",
          cast: [
            Cast(name: "Leonardo DiCaprio", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQm136OOsxYg4SaWYSba4Ma5xrU_my7UJxjs36tKGwBYdTEiDEH-Ti9mH6wjdfDjU18mtCEI2DT1rrGQrcLpOmJ7EQMJew6dCIoWnnzoTU&s=10"),
            Cast(name: "Joseph Gordon-Levitt", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSycmai8Z2s7rR4orax6MGSFxPLA1n1NSOPS2uLe03XGCn6_yHuFxSoAIAruir69ezChd37lwH0V6fw2GcS2ddJLaSJVrpJ0bHm0PWisnA&s=10"),
            Cast(name: "Elliot Page", photo: "https://encrypted-tbn2.gstatic.com/licensed-image?q=tbn:ANd9GcTgPXOzxLbLUTs89DAnVSdhBN9rEdi8ODX5CyRc2TK4jkiTDUo5UXnSlBcUAXgd1k6bhQ-4uH_PA6Jc8r0")
          ]),

    Movie(title: "Interstellar", genre: "Sci-Fi", rating: "8.7", color: .purple,
          poster: "PASTE_POSTER_URL",
          description: "Astronauts travel through space to find a new home for humans.",
          year: "2014", duration: "2h 49m", tomato: "73%",
          longDescription: "Earth is dying and food is running out. A former pilot joins a team of astronauts who travel through a wormhole to search distant planets for a new home, while his daughter waits for him back on Earth.",
          cast: [
            Cast(name: "Matthew McConaughey", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Anne Hathaway", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Jessica Chastain", photo: "PASTE_PHOTO_URL")
          ]),

    Movie(title: "Batman", genre: "Action", rating: "9.0", color: .orange,
          poster: "PASTE_POSTER_URL",
          description: "A masked hero fights crime to protect Gotham City.",
          year: "2008", duration: "2h 32m", tomato: "94%",
          longDescription: "Batman faces his greatest test when a chaotic criminal called the Joker spreads fear across Gotham City. The hero must decide how far he will go to stop him, and what it will cost the city he protects.",
          cast: [
            Cast(name: "Christian Bale", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Heath Ledger", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Gary Oldman", photo: "PASTE_PHOTO_URL")
          ]),

    Movie(title: "Joker", genre: "Drama", rating: "8.4", color: .green,
          poster: "PASTE_POSTER_URL",
          description: "A lonely man slowly turns into a dangerous criminal.",
          year: "2019", duration: "2h 02m", tomato: "68%",
          longDescription: "A struggling clown lives with his mother and dreams of making people laugh. Ignored and mistreated by society, he slowly loses his grip and becomes the violent figure the city comes to fear.",
          cast: [
            Cast(name: "Joaquin Phoenix", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Robert De Niro", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Zazie Beetz", photo: "PASTE_PHOTO_URL")
          ]),

    Movie(title: "Dune", genre: "Sci-Fi", rating: "8.0", color: .brown,
          poster: "PASTE_POSTER_URL",
          description: "A young man fights for control of a desert planet.",
          year: "2021", duration: "2h 35m", tomato: "83%",
          longDescription: "A gifted young heir travels with his family to the dangerous desert planet Arrakis, the only source of a precious spice. When betrayal strikes, he must survive and unite the people of the desert.",
          cast: [
            Cast(name: "Timothée Chalamet", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Zendaya", photo: "PASTE_PHOTO_URL"),
            Cast(name: "Rebecca Ferguson", photo: "PASTE_PHOTO_URL")
          ])
]
