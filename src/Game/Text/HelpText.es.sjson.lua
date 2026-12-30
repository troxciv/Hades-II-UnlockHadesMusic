---@meta _
---@diagnostic disable

local order = {
  "Id",
  "DisplayName",
  "Description"
}

local newData = {
  {
     Id = "WorldUpgradeMusicPlayerModsNikkelMUnlockHadesMusic",
     DisplayName = "Rescate de las Escrituras de Orfeo",
     Description = "Permite a la {$Keywords.MusicPlayer} tocar temas compuestos originalmente por Orfeo y escuchados en la Morada de Hades."
  },
  {
     Id = "WorldUpgradeMusicPlayerModsNikkelMUnlockHadesMusic_Flavor",
     Description = "Aunque Orfeo no esté aquí con nosotros, su música estará. De esta manera, podrás sentirte más cercana a tu familia y a tu hogar."
  },
}

local helpTextFile = rom.path.combine(rom.paths.Content, 'Game/Text/es/HelpText.es.sjson')

sjson.hook(helpTextFile, function(data)
  for _, newHelpText in ipairs(newData) do
    table.insert(data.Texts, sjson.to_object(newHelpText, order))
  end
end)
