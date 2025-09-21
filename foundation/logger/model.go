package logger

import (
	"context"
	"log/slog"
	"time"
)

type Level slog.Level

//Level是int别名,slog.LevelDebug = -4
const (
	LevelDebug = Level(slog.LevelDebug)
	LevelInfo = Level(slog.LevelInfo)
	LevelWarn = Level(slog.LevelWarn)
	LevelError = Level(slog.LevelError)
)


//需要记录的
type Record struct {
	Time time.Time
	Message string
	Level Level
	Attributes map[string]any
}

//
func toRecord(r slog.Record) Record {
	atts := make(map[string]any ,r.NumAttrs())
	f := func(attr slog.Attr) bool {
		atts[attr.Key] = attr.Value.Any()
		return true
	}
	r.Attrs(f)
	return Record{
		Time: r.Time,
		Message: r.Message,
		Level: Level(r.Level),
		Attributes: atts,
	}
}

//
type EventFn func(ctx context.Context ,r  Record)

type Events struct {
	Debug EventFn
	Info EventFn
	Warn EventFn
	Error EventFn
}