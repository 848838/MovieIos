import SwiftUI

import SwiftUI

let allMovies = [
    Movie(title: "Avengers", genre: "Action", rating: "8.5", color: .red,
          poster: "https://thumb.wikimedia.org/wikipedia/en/thumb/8/8a/The_Avengers_%282012_film%29_poster.jpg/250px-The_Avengers_%282012_film%29_poster.jpg?utm_source=en.wikipedia.org&utm_campaign=parser&utm_content=thumbnail",
          description: "Earth's heroes team up to stop a huge alien attack.",
          year: "2018", duration: "2h 29m", tomato: "85%",
          longDescription: "When the Mad Titan Thanos comes to collect the Infinity Stones, the Avengers must join forces with new allies. Together they fight across Earth and space to protect half of all life in the universe.",
          cast: [
            Cast(name: "Robert Downey Jr.", photo: "https://upload.wikimedia.org/wikipedia/commons/a/a9/RobertDowneyJr-byPhilipRomano7_%28cropped%29.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original"),
            Cast(name: "Chris Evans", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFnsmiK_9Sa-OMYPWiba1X0WvYBshS9mgrwRoO2oI5SX7f35xhBX-MSIrTK87H0Owk9xOuorUO1FF6kVGmGuZEBntMV999UfLUGlwxvi4&s=10"),
            Cast(name: "Scarlett Johansson", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSC6FuUBYa7o3VrCKPHCa2QB1e8AX50Ob3bY1cp1REAOa_D95wjpuCEnN07LOktW4gyGHrtTBjpkXgRe_ob1iNIkvKsf_gUPmwbsYYzGw&s=10")
          ]),

    Movie(title: "Inception", genre: "Sci-Fi", rating: "8.8", color: .blue,
          poster: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR42MpsAgrw1dBlvBlxBml22hYBfQ541eeI6GL4f3IJUmXEA4TKs1ZNw0sGD2cQs6PgGjdDKA&s=10",
          description: "A thief enters people's dreams to steal their secrets.",
          year: "2010", duration: "2h 28m", tomato: "87%",
          longDescription: "A skilled thief steals secrets by entering people's dreams. He is offered one last job: plant an idea in a target's mind. To do it, his team must go dream within a dream, where time and danger grow at every level.",
          cast: [
            Cast(name: "Leonardo DiCaprio", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQm136OOsxYg4SaWYSba4Ma5xrU_my7UJxjs36tKGwBYdTEiDEH-Ti9mH6wjdfDjU18mtCEI2DT1rrGQrcLpOmJ7EQMJew6dCIoWnnzoTU&s=10"),
            Cast(name: "Joseph Gordon-Levitt", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSycmai8Z2s7rR4orax6MGSFxPLA1n1NSOPS2uLe03XGCn6_yHuFxSoAIAruir69ezChd37lwH0V6fw2GcS2ddJLaSJVrpJ0bHm0PWisnA&s=10"),
            Cast(name: "Elliot Page", photo: "https://encrypted-tbn2.gstatic.com/licensed-image?q=tbn:ANd9GcTgPXOzxLbLUTs89DAnVSdhBN9rEdi8ODX5CyRc2TK4jkiTDUo5UXnSlBcUAXgd1k6bhQ-4uH_PA6Jc8r0")
          ]),

    Movie(title: "Interstellar", genre: "Sci-Fi", rating: "8.7", color: .purple,
          poster: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBSFvKrpBpsp20DaE6tI07QodRxaDUtdkjLaFIhkMi52yFoeoGYV6jJBHxngsxn3M6EUAcHQ&s=10",
          description: "Astronauts travel through space to find a new home for humans.",
          year: "2014", duration: "2h 49m", tomato: "73%",
          longDescription: "Earth is dying and food is running out. A former pilot joins a team of astronauts who travel through a wormhole to search distant planets for a new home, while his daughter waits for him back on Earth.",
          cast: [
            Cast(name: "Matthew McConaughey", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVTXuTUwcK_UPluRbYlX3KlZrnPBjMR6usSFOoxgmprXKEJ2ILl8E0ACiJ7h3Ee0ez2hdRPMsQFudWmQTi4x9D9OkrU2eB2qlhMrYTqg&s=10"),
            Cast(name: "Anne Hathaway", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKOZ4rvX53Ds1W5F4plNmKHRsd7GaCuTj6MUbcpzx4AaKrpxzethP6iEGd3Mr3svl5e6v5oEscP6jdtKEupQZgqAK8tTxFhNaRAfT8tA&s=10"),
            Cast(name: "Jessica Chastain", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUkTxmOuhNhswVe3HgCs1rdxex-EEfKYqDusBdhguR3DWk4h-JyEk9j86tArizJhqCSPZfGu4D-ZVTbE5ccAgTRM0IU8QRU9n7YOC_1Q&s=10")
          ]),

    Movie(title: "Batman", genre: "Action", rating: "9.0", color: .orange,
          poster: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpBe60c9kFRV8nw3Hsz0QM1rQvUeAFv74RNvLQxLZ5OmG4ZkoiMG-90FsuRAYSm_XulDa9&s=10",
          description: "A masked hero fights crime to protect Gotham City.",
          year: "2008", duration: "2h 32m", tomato: "94%",
          longDescription: "Batman faces his greatest test when a chaotic criminal called the Joker spreads fear across Gotham City. The hero must decide how far he will go to stop him, and what it will cost the city he protects.",
          cast: [
            Cast(name: "Christian Bale", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9dENJNd_KxaTJR7QwHGFSdV1_453EJpZ-ucSLvQBjxxqkZFj51ZQCdFzDD2e_HuYjC970xBdGIS5vlX-dWeEthrBt1iD7BUBERxwN4xY&s=10"),
            Cast(name: "Heath Ledger", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUSvS-vT61MdEgDJTk7o6TDiOE3PHrK72NTvPYzf9y-LEBBsIa1ZXfcDdMqfitcoqlNwixWit3WocQTq_IFdvZ9OYLSswK7AYmI7Lbz9Y&s=10"),
            Cast(name: "Gary Oldman", photo: "https://upload.wikimedia.org/wikipedia/commons/e/e7/Gary_Oldman_%2813925515511%29_%28cropped%29.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original")
          ]),

    Movie(title: "Joker", genre: "Drama", rating: "8.4", color: .green,
          poster: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkNeYGwWeQEwOoPhxW93QIeNUWnLmEvMPwTw9AlDBGN4uXjIAcOEwz2z2yZL8BpXHp3ZYyjQ&s=10",
          description: "A lonely man slowly turns into a dangerous criminal.",
          year: "2019", duration: "2h 02m", tomato: "68%",
          longDescription: "A struggling clown lives with his mother and dreams of making people laugh. Ignored and mistreated by society, he slowly loses his grip and becomes the violent figure the city comes to fear.",
          cast: [
            Cast(name: "Joaquin Phoenix", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTBp-7FNSbqxA91AWM4_lmVL6fEkRHQn0_t5lB8-o1yHcBu9BCmjYJK7TdZlUvw1KFW_FhnXL-lANAuEbtzKuHXQtXaWGjLSqo_PTuyZg&s=10"),
            Cast(name: "Robert De Niro", photo: "https://encrypted-tbn2.gstatic.com/licensed-image?q=tbn:ANd9GcSM1xm4Hmgs8_lBVY9yGOWLKVzjWulWO6BsDbJ8w9i6jKqOUUJFCCAPu36Aro9UKuxbG8FM34apxajpVkA"),
            Cast(name: "Zazie Beetz", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRP6LRaEbb5Ma4U5P9uWQN9auJQyTn6A4UBmrwykOMqxNFI1WFfrqDSwYhvxK3v6aJIUKK421KUIERwpb2rm6yu7ZC1Z4sqz__iubR-ZI&s=10")
          ]),

    Movie(title: "Dune", genre: "Sci-Fi", rating: "8.0", color: .brown,
          poster: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSt7xlJEzb-xopDqcQ6iw9SbY8PAlJN8H7DYUzTqmZkwLT9o8JXv6YWvDMGRKwkyRnf6RHzGg&s=10",
          description: "A young man fights for control of a desert planet.",
          year: "2021", duration: "2h 35m", tomato: "83%",
          longDescription: "A gifted young heir travels with his family to the dangerous desert planet Arrakis, the only source of a precious spice. When betrayal strikes, he must survive and unite the people of the desert.",
          cast: [
            Cast(name: "Timothée Chalamet", photo: "https://encrypted-tbn1.gstatic.com/licensed-image?q=tbn:ANd9GcRYypnv6rj1yMXICg4EngoGLvEROG12XyWB3jRrHRFXTov4X15T5uZGeG5Ljdv3m6eB4ZC7R6V7cnxvPZs"),
            Cast(name: "Zendaya", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQr9zy3kXuP_jaQ8eJf30YQay-b0ICGUifrfXqPuVgyxSCS6NH-3Jy38UZ4IZZk_E84J7qzEhImnRCeL3v6QPVyrMLBEHvrFvi1GRngQ&s=10"),
            Cast(name: "Rebecca Ferguson", photo: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIQWLgNl5NshgghLvNUW-F7tev5D7Ipe3kdNiu7oYyAkQUq_Pz1x8fgqKriaGhnkeWIRm9DArjPGnyYzI7lj4rCLr3PjuHGlMC89CCI-U&s=10")
          ])
]
