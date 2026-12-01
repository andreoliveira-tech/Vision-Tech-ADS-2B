// PATCH limitado ao status de OS atribuída à identidade autenticada.
query "minhas-ordens/{id_os}/status" verb=PATCH {
  api_group = "Ordens de Serviço"
  auth = "user"

  input {
    int id_os
    enum status {
      values = ["Aguardando avaliação", "Em manutenção", "Aguardando peça", "Concluído", "Entregue"]
    }
  }

  stack {
    function.run "ordens/obter_tecnico_autenticado" {
      input = {user_id: $auth.id}
    } as $tecnico

    db.get ordem_servico {
      field_name = "id"
      field_value = $input.id_os
    } as $existente

    precondition ($existente != null && $existente.id_tecnico == $tecnico.id_tecnico) {
      error_type = "notfound"
      error = "Ordem de servico nao encontrada."
    }

    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $corpo_original

    precondition (($corpo_original|keys|count) == 1 && ($corpo_original|keys|first) == "status") {
      error_type = "inputerror"
      error = "Apenas o campo status e permitido."
    }

    db.edit ordem_servico {
      field_name = "id"
      field_value = $existente.id
      data = {status: $input.status}
    } as $atualizada
  }

  response = {
    id_os: $atualizada.id
    status: $atualizada.status
  }
}
