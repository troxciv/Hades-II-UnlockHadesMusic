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
     DisplayName = "Rescate de las Partituras de Orfeo",
     Description = "Permite al {$Keywords.MusicPlayer} tocar piezas musicales creadas originalmente por Orfeo y disfrutadas en la Morada de Hades."
  },
  {
     Id = "WorldUpgradeMusicPlayerModsNikkelMUnlockHadesMusic_Flavor",
     Description = "Aunque Orfeo no pueda estar aquí con nosotros, su música podrá. Así podrás sentirte más cerca de tu familia y tu hogar perdidos.."
  },
}

local helpTextFile = rom.path.combine(rom.paths.Content, 'Game/Text/es/HelpText.es.sjson')

sjson.hook(helpTextFile, function(data)
  for _, newHelpText in ipairs(newData) do
    table.insert(data.Texts, sjson.to_object(newHelpText, order))
  end
end)
