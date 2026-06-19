MERGE INTO category (id, name, code, sort_order, enabled, created_at, updated_at) KEY(id) VALUES
(1, 'Recommend', 'recommend', 1, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'Domestic', 'domestic', 2, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'Technology', 'tech', 3, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 'Finance', 'finance', 4, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(5, 'Video', 'video', 5, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

MERGE INTO source (id, name, website, api_provider, created_at, updated_at) KEY(id) VALUES
(1, 'Juhe Data', 'https://www.juhe.cn/docs/api/id/235', 'juhe', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'Jisu Data', 'https://www.jisuapi.com/api/news/', 'jisu', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'Science Daily Demo', 'https://www.stdaily.com/', 'demo', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 'Xinhua Demo', 'https://www.news.cn/', 'demo', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

MERGE INTO app_user (id, username, nickname, avatar_url, created_at, updated_at) KEY(id) VALUES
(1, 'demo', 'Demo User', '', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

MERGE INTO news_article (
  id, category_id, source_id, external_id, title, summary, author, thumbnail_url, content,
  publish_time, last_update_time, read_count, is_video, status, deleted, created_at, updated_at
) KEY(id) VALUES
(1, 3, 3, 'demo-tech-001', 'New smart terminals speed up industry applications', 'Smart terminals are being used in traffic, medical, education and public service scenarios.', 'Science Daily Demo',
'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=900&q=80',
'<p>Several companies recently released new smart terminal products with better chips, communication and interaction capabilities.</p><p>News, video and public service apps are paying more attention to real-time content and mobile reading.</p><p>This course project simulates the core workflow of a mobile news client with API data, local cache and reading statistics.</p>',
DATEADD('MINUTE', -35, CURRENT_TIMESTAMP), DATEADD('MINUTE', -10, CURRENT_TIMESTAMP), 82100, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 4, 'demo-domestic-001', 'Digital public services make mobile apps the main entry', 'Many cities are improving digital public services, and mobile apps are becoming the main information entrance.', 'Xinhua Demo',
'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80',
'<p>Digital public service upgrades are changing how citizens receive information.</p><p>A news app should clearly show title, thumbnail, read count and update time on the list page, then show full mixed text and image content on the detail page.</p>',
DATEADD('HOUR', -1, CURRENT_TIMESTAMP), DATEADD('MINUTE', -20, CURRENT_TIMESTAMP), 124000, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 4, 1, 'demo-finance-001', 'Digital economy creates new mobile reading demand', 'Digital economy development is increasing demand for timely finance and business news on mobile devices.', 'Juhe Data',
'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=900&q=80',
'<p>As the digital economy grows, users require faster and clearer finance news.</p><p>Mobile news programs can help users find key information through categories, search and hot news lists.</p>',
DATEADD('HOUR', -3, CURRENT_TIMESTAMP), DATEADD('HOUR', -1, CURRENT_TIMESTAMP), 37600, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 1, 2, 'demo-recommend-001', 'AI assistants enter the news production workflow', 'AI technology is used for title extraction, summary generation and content review.', 'Jisu Data',
'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=900&q=80',
'<p>In the news production workflow, AI assistants can help with classification, summary extraction and risk reminders.</p><p>For this course project, API data is converted into a unified model and then displayed by the mobile frontend.</p>',
DATEADD('HOUR', -4, CURRENT_TIMESTAMP), DATEADD('MINUTE', -42, CURRENT_TIMESTAMP), 76000, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(5, 1, 4, 'demo-recommend-002', 'Low-altitude economy pilot projects attract attention', 'Application scenarios such as logistics, inspection and emergency rescue are growing quickly.', 'Xinhua Demo',
'https://images.unsplash.com/photo-1487887235947-a955ef187fcc?auto=format&fit=crop&w=900&q=80',
'<p>The low-altitude economy has become a recent industry topic.</p><p>Mobile news products can use video and mixed text-image content to help users understand complex information.</p>',
DATEADD('HOUR', -5, CURRENT_TIMESTAMP), DATEADD('HOUR', -2, CURRENT_TIMESTAMP), 53800, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(6, 3, 3, 'demo-tech-002', 'Cloud computing platforms improve media delivery speed', 'Cloud platforms help news applications deliver images, videos and text content more efficiently.', 'Science Daily Demo',
'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=900&q=80',
'<p>Cloud computing gives mobile news products better scalability during peak traffic.</p><p>With CDN and cache strategies, users can open list pages and detail pages faster.</p>',
DATEADD('HOUR', -6, CURRENT_TIMESTAMP), DATEADD('HOUR', -3, CURRENT_TIMESTAMP), 42100, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(7, 2, 4, 'demo-domestic-002', 'Smart transport data services launch in several cities', 'Transport information services are being connected to mobile terminals for real-time public updates.', 'Xinhua Demo',
'https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=900&q=80',
'<p>Smart transport data services can provide route updates, travel reminders and public notices.</p><p>Mobile news apps are useful channels for this kind of timely information.</p>',
DATEADD('HOUR', -7, CURRENT_TIMESTAMP), DATEADD('HOUR', -4, CURRENT_TIMESTAMP), 31700, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(8, 4, 1, 'demo-finance-002', 'New energy companies report strong market demand', 'New energy companies are seeing steady demand from transportation, storage and consumer markets.', 'Juhe Data',
'https://images.unsplash.com/photo-1509391366360-2e959784a276?auto=format&fit=crop&w=900&q=80',
'<p>New energy continues to be an important finance and industry topic.</p><p>Investors and readers expect clear summaries, charts and fast updates from mobile news platforms.</p>',
DATEADD('HOUR', -8, CURRENT_TIMESTAMP), DATEADD('HOUR', -5, CURRENT_TIMESTAMP), 68400, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(9, 1, 2, 'demo-recommend-003', 'Short video news becomes a popular information format', 'Short videos help users quickly understand complex topics and daily hot events.', 'Jisu Data',
'https://images.unsplash.com/photo-1492724441997-5dc865305da7?auto=format&fit=crop&w=900&q=80',
'<p>Video news is becoming an important part of mobile news products.</p><p>The project includes a video list page to meet the course requirement for video browsing.</p>',
DATEADD('HOUR', -9, CURRENT_TIMESTAMP), DATEADD('HOUR', -6, CURRENT_TIMESTAMP), 91300, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(10, 3, 3, 'demo-tech-003', 'Data security tools protect mobile application content', 'Security tools help protect user data, API keys and content transmission in mobile applications.', 'Science Daily Demo',
'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&w=900&q=80',
'<p>Data security is important for news applications that connect to external APIs.</p><p>API keys should be stored in configuration files or environment variables instead of frontend code.</p>',
DATEADD('HOUR', -10, CURRENT_TIMESTAMP), DATEADD('HOUR', -7, CURRENT_TIMESTAMP), 28600, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 4, 1, 'demo-finance-003', 'Consumer market activity rises during online shopping season', 'Online shopping campaigns increase logistics, payment and digital service activity.', 'Juhe Data',
'https://images.unsplash.com/photo-1516321497487-e288fb19713f?auto=format&fit=crop&w=900&q=80',
'<p>The consumer market is active during online shopping seasons.</p><p>Finance news readers often focus on market changes, company performance and service innovation.</p>',
DATEADD('HOUR', -11, CURRENT_TIMESTAMP), DATEADD('HOUR', -8, CURRENT_TIMESTAMP), 45900, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(12, 2, 4, 'demo-domestic-003', 'Digital education platforms expand mobile learning services', 'Education platforms are expanding mobile services for students, teachers and parents.', 'Xinhua Demo',
'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=900&q=80',
'<p>Digital education platforms provide learning materials, notices and public information through mobile apps.</p><p>News display programs can reuse similar list, search and detail page patterns.</p>',
DATEADD('HOUR', -12, CURRENT_TIMESTAMP), DATEADD('HOUR', -9, CURRENT_TIMESTAMP), 50800, 0, 1, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

MERGE INTO news_image (id, article_id, image_url, caption, sort_order, created_at) KEY(id) VALUES
(1, 1, 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=900&q=80', 'Smart terminal application scenario', 1, CURRENT_TIMESTAMP),
(2, 2, 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80', 'City public service scenario', 1, CURRENT_TIMESTAMP);

MERGE INTO video_news (
  id, article_id, title, cover_url, video_url, duration_seconds, source_name,
  publish_time, play_count, status, created_at, updated_at
) KEY(id) VALUES
(1, 4, 'One minute review of weekly industry highlights', 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=900&q=80',
'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4', 208, 'Science Daily Demo', DATEADD('HOUR', -1, CURRENT_TIMESTAMP), 16800, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 5, 'Low-altitude economy application scenarios', 'https://images.unsplash.com/photo-1487887235947-a955ef187fcc?auto=format&fit=crop&w=900&q=80',
'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4', 156, 'Xinhua Demo', DATEADD('HOUR', -3, CURRENT_TIMESTAMP), 9200, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

MERGE INTO system_config (id, config_key, config_value, description, created_at, updated_at) KEY(id) VALUES
(1, 'news.api.provider', 'demo', 'Use demo data by default. It can be switched to juhe or jisu later.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'news.cache.minutes', '30', 'News API cache duration in minutes.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'news.default.category', 'recommend', 'Default category on the home page.', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
