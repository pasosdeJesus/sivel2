# frozen_string_literal: true

# Ejecutar con
# bin/rails runner -e development scripts/elimina_casos_por_ids.rb 101 102

require_relative "auxiliar_eliminar"

ln = ARGV.filter_map { |a| a.to_i if a.to_i.positive? }
puts ln

eliminar_casos("SELECT id FROM sivel2_gen_caso WHERE id IN (#{ln.join(",")})")
