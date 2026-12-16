-- Review the longest caption delay
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.subtitles (id TEXT PRIMARY KEY, voice_ms BIGINT, caption_ms BIGINT);

INSERT INTO unishop.subtitles VALUES ('A', 1000, 1120), ('B', 4100, 4980), ('C', 6000, 5900);

SELECT id, caption_ms - voice_ms AS delay_ms
FROM unishop.subtitles
ORDER BY delay_ms DESC;

SELECT id
FROM unishop.subtitles
WHERE ABS(caption_ms - voice_ms) > 500;
