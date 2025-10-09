class Estudiante < ApplicationRecord
  # No permitir campos vacíos
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_nacimiento, :edad, :celular, 
            presence: { message: "no puede estar vacío" }

  # Solo números en el campo celular
  validates :celular, numericality: { only_integer: true, message: "solo puede contener números" }

  # Edad debe ser un número positivo (opcional)
  validates :edad, numericality: { greater_than: 0, message: "debe ser mayor que cero" }
end
