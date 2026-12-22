export interface Project {
	slug: string;
	github?: string;
	live?: string;
	image?: string;
	stack: string[];
	ru: { title: string; description: string; image?: string };
	en: { title: string; description: string; image?: string };
}

export const projects: Project[] = [
	{
		slug: 'dskr-dev',
		github: 'https://github.com/skrylnikov/dskr.dev',
		live: 'https://dskr.dev',
		stack: ['Astro', 'MDX', 'TypeScript', 'CSS'],
		ru: {
			title: 'dskr.dev',
			description: 'Личный блог о разработке, собственных проектах и вещах, которые интересно разбирать на практике.',
		},
		en: {
			title: 'dskr.dev',
			description: 'A personal blog about software development, side projects, and things worth understanding by building.',
		},
	},
	{
		slug: 'phoronis',
		github: 'https://github.com/skrylnikov/Phoronis-tg-bot',
		live: 'https://t.me/PhoronisBot',
		image: '/assets/telegram-bot-six-years/hero.png',
		stack: ['TypeScript', 'grammY', 'PostgreSQL', 'Prisma', 'OpenRouter', 'pgvector'],
		ru: {
			title: 'Phoronis / Ио',
			description: 'Telegram-бот с AI-возможностями, памятью, контекстом чата, обработкой изображений и голосовых сообщений.',
		},
		en: {
			title: 'Phoronis / Io',
			description: 'An AI-powered Telegram bot with chat context, memory, image and voice processing, and vector search.',
		},
	},
	{
		slug: 'dskr-photos',
		github: 'https://github.com/skrylnikov/photo-lib',
		live: 'https://dskr.photos',
		image: '/assets/dskr-photos.png',
		stack: ['React', 'TypeScript', 'Vite', 'Fastify', 'SQLite'],
		ru: {
			title: 'dskr.photos',
			description: 'Фотоальбомы с авторскими подборками снимков из поездок, прогулок и городских событий.',
		},
		en: {
			title: 'dskr.photos',
			description: 'Curated photo albums featuring images from trips, walks, and city events.',
		},
	},
	{
		slug: 'orbital',
		live: 'https://orbital.dskr.dev',
		stack: [],
		ru: { title: 'Orbital', image: '/assets/orbital-ru.webp', description: 'Интерактивные итоги 2026 года в моей домашней лаборатории. Как я перешёл от Docker Compose к кластеру k3s, что хранится на домашних серверах и сколько устройств подключено к умному дому.' },
		en: { title: 'Orbital', image: '/assets/orbital-en.webp', description: 'An interactive look back at my home lab in 2026. How I moved from Docker Compose to a k3s cluster, what’s on my servers and how many devices make up my smart home.' },
	},
];
