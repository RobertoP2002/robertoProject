from django.urls import path
from pobleteApp.views import (
    clientes, crearCliente, editarCliente, eliminarCliente,
    especies, crearEspecie, editarEspecie, eliminarEspecie,
    mascotas, crearMascota, editarMascota, eliminarMascota,
    medicamentos, crearMedicamento, editarMedicamento, eliminarMedicamento, exportar_medicamentos_excel, 
    exportar_medicamentos_excel, exportar_medicamentos_pdf, exportar_clientes_excel, exportar_clientes_pdf, 
    exportar_mascotas_excel, exportar_mascotas_pdf, exportar_especies_excel, exportar_especies_pdf, api_mascotas_por_especie
)

urlpatterns = [
    path('clientes/', clientes, name='clientes'),
    path('ccliente/', crearCliente, name='ccliente'),
    path('editcliente/<str:rut>', editarCliente, name='ecliente'),
    path('eliminarcliente/<str:rut>', eliminarCliente),
    path('clientesexcel/', exportar_clientes_excel, name='clientesexcel'),
    path('clientespdf/', exportar_clientes_pdf, name='clientespdf'),
    
    path('especies/', especies, name='especies'),
    path('cespecie/', crearEspecie, name='cespecie'),
    path('editespecie/<int:id>', editarEspecie, name='eespecie'),
    path('eliminarespecie/<int:id>', eliminarEspecie),
    path('especiesexcel/', exportar_especies_excel, name='especiesexcel'),
    path('especiespdf/', exportar_especies_pdf, name='especiespdf'),
    
    path('mascotas/', mascotas, name='mascotas'),
    path('cmascota/', crearMascota, name='cmascota'),
    path('editmascota/<int:id>', editarMascota, name='emascota'),
    path('eliminarmascota/<int:id>', eliminarMascota),
    path('mascotasexcel/', exportar_mascotas_excel, name='mascotasexcel'),
    path('mascotaspdf/', exportar_mascotas_pdf, name='mascotaspdf'),
    
    path('medicamentos/', medicamentos, name='medicamentos'),
    path('cmedicamento/', crearMedicamento, name='cmedicamento'),
    path('editmedicamento/<int:id>', editarMedicamento, name='emedicamento'),
    path('eliminarmedicamento/<int:id>', eliminarMedicamento),
    path('medicamentosexcel/', exportar_medicamentos_excel, name='medicamentosexcel'),
    path('medicamentospdf/', exportar_medicamentos_pdf, name='medicamentospdf'),
    path('api/mascotas-por-especie/', api_mascotas_por_especie, name='api_mascotas_especie'),

]