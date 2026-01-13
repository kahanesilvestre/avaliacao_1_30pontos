-- kahane e maria clara
--site de jogos friv



create table jogos (
id_jogos serial primary key,
nome varchar (50) not null,
genero varchar (50) not null,
quantidade_jogadores int
);

create table usuarios (
id_usuarios serial primary key,
nome varchar (50) not null,
email varchar (100) not null,
telefone varchar (17),
fk_jogos int not null references jogos (id_jogos)
);


insert into jogos (nome, genero, quantidade_jogadores)
values ('solitario','cartas',1),
('moto x3n', 'corrida', 2),
('ludo', 'estrategia', 3),
('Counter-Strike','FPS',10), 
('League of Legends','MOBA',10), 
('FIFA 25','Esportes',22),
('Minecraft','Sandbox',8), 
('The Witcher 3','RPG',1), 
('Valorant','FPS',10), 
('Fortnite','Battle Royale',100),
('Among Us','Party',10), 
('Overcooked','Coop',4), 
('Street Fighter VI','Luta',2), 
('GTA V','Ação',30),
('Rocket League','Esportes',6), 
('Diablo IV','RPG',4), 
('PUBG','Battle Royale',100), 
('Hearthstone','Cartas',2), 
('Dota 2','MOBA',10);


insert into usuarios (nome, email, telefone, fk_jogos)
values ('carlos', 'carlos@gmail.com', 981043874, 1),
('maria', 'maria@gmail.com', 981043875, 2),
('kahane', 'kahane@gmail.com', 981043876, 3),
('João','joao@gmail.com','981043877',5), 
('Ana','ana@gmail.com','981043878',6), 
('Pedro','pedro@gmail.com','981043879',7),
('Lucas','lucas@gmail.com','981043880',8),
('Fernanda','fernanda@gmail.com','981043881',9), 
('Rafael','rafael@gmail.com','981043882',10), 
('Juliana','juliana@gmail.com','981043883',11), 
('Marcos','marcos@gmail.com','981043884',12), 
('Patrícia','patricia@gmail.com','981043885',13), 
('Roberto','roberto@gmail.com','981043886',14), 
('Camila','camila@gmail.com','981043887',15), 
('André','andre@gmail.com','981043888',16), 
('Beatriz','beatriz@gmail.com','981043889',17), 
('Felipe','felipe@gmail.com','981043890',18), 
('Larissa','larissa@gmail.com','981043891',19),
('Thiago','thiago@gmail.com','981043892',20),
('Sofia','sofia@gmail.com','981043893',4);

select count (quantidade_jogadores)
from jogos 
where quantidade_jogadores is  not null;

select * from usuarios;

select j.nome, 
count (u.id_usuarios) 
as qtd_usuarios 
from jogos j 
left join usuarios u 
on j.id_jogos = u.fk_jogos 
group by j.nome;


create or replace trigger trg_aumentar
before insert on jogos 
for each row execute function aumentar();

create or replace function aumentar()
returns trigger as $$
begin
new.genero = upper (new.genero);
return new;
end
$$ language plpgsql



insert into jogos (nome, genero, quantidade_jogadores)
values ('craps', 'cassino', 1),
('Gran Turismo 7','Corrida',2),
('NBA 2K25','Esportes',10), 
('Resident Evil 4 Remake','Terror',1), 
('Dark Souls III','RPG',1), 
('Mortal Kombat 11','Luta',2), 
('Fall Guys','Party',60), 
('Pokémon Scarlet','RPG',1), 
('Animal Crossing: New Horizons','Simulação',8), 
('Cyberpunk 2077','RPG',1), 
('Starfield','RPG',1), 
('The Sims 4','Simulação',8),
('Clash Royale','Cartas',2), 
('Gears of War 5','Ação',4), 
('Halo Infinite','FPS',16),
('Sekiro: Shadows Die Twice','Aventura',1), 
('Cuphead','Plataforma',2);
