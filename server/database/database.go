package database

import (
	"github.com/jmoiron/sqlx"
	_ "github.com/go-sql-driver/mysql"
	"github.com/morpheuszero/starter-template/server/util"
)

type AppDataSource struct {
	DB *sqlx.DB
}

func NewAppDataSource() *AppDataSource {
	return &AppDataSource{}
}

func (d *AppDataSource) Connect(dbConnectionString string) {
	db, err := sqlx.Connect("mysql", dbConnectionString)
	if err != nil {
		panic(err)
	}
	d.DB = db
	err = d.DB.Ping()
	if err != nil {
		panic(err)
	}
	util.LogInfo("Connected to database")
}
