package cmd

import (
	"github.com/morpheuszero/starter-template/config"
	"github.com/morpheuszero/starter-template/server"
)

type ServerCommand struct {
}

func (s *ServerCommand) Execute() error {
	appConfig := config.NewAppConfig()

	server := server.NewAppServer(appConfig)
	server.Start()
	return nil
}
