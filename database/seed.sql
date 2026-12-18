-- donnees pour tester

INSERT INTO quiz (title, img_url) VALUES
('Animaux', ''),
('Sport', ''),
('Cuisine', ''),
('Voyages', ''),
('Manga', ''),
('Musique', '');

INSERT INTO levels (name, min_score) VALUES
('facile', 0),
('moyen', 6),
('difficile', 8);

INSERT INTO questions (question, option_1, option_2, option_3, option_4, correct_option, quiz_id, level_id) VALUES
('Quel est le plus grand mammifere ?', 'Elephant', 'Baleine bleue', 'Girafe', 'Orque', 2, 1, 1),
('Combien de joueurs dans une equipe de foot ?', '9', '10', '11', '12', 3, 2, 1),
('La paella vient de quel pays ?', 'Italie', 'Mexique', 'Portugal', 'Espagne', 4, 3, 1),
('Capitale du Japon ?', 'Kyoto', 'Osaka', 'Tokyo', 'Seoul', 3, 4, 1),
('Le heros de One Piece ?', 'Naruto', 'Luffy', 'Goku', 'Ichigo', 2, 5, 1),
('Combien de cordes sur une guitare ?', '4', '5', '6', '7', 3, 6, 1);
