from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.core.files.storage import FileSystemStorage
from django.db.models import RestrictedError, Count
from pobleteApp.forms import ClienteForm, EspecieForm, MascotaForm, MedicamentoForm, MedicamentoFiltro, RegistroForm, ClienteFiltro
from pobleteApp.models import Cliente, Especie, Mascota, Medicamento
import xlwt
from django.http import HttpResponse, JsonResponse 
from django.contrib.auth.decorators import login_required, permission_required  
from django.views.decorators.cache import never_cache
from io import BytesIO      
from reportlab.platypus import SimpleDocTemplate, Table
from reportlab.lib.pagesizes import A4
from django.core.paginator import Paginator
from django.contrib.auth.models import Group

@never_cache
@login_required(login_url='/accounts/login')
def inicio(request):
    total_clientes = Cliente.objects.count()
    total_mascotas = Mascota.objects.count()
    total_medicamentos = Medicamento.objects.count()
    total_especies = Especie.objects.count()
    
    data = {
        'total_clientes': total_clientes,
        'total_mascotas': total_mascotas,
        'total_medicamentos': total_medicamentos,
        'total_especies': total_especies,
    }
    return render(request, 'index.html', data)

@never_cache
@login_required(login_url='/accounts/login')
def dashboard(request):
    total_clientes = Cliente.objects.count()
    total_mascotas = Mascota.objects.count()
    total_medicamentos = Medicamento.objects.count()
    total_especies = Especie.objects.count()
    
    mascotas_por_especie = Mascota.objects.values('especie__nombre').annotate(
        total=Count('codigo')
    ).order_by('-total')
    
    clientes_top = Cliente.objects.annotate(
        num_mascotas=Count('mascotas')
    ).order_by('-num_mascotas')[:5]
    
    data = {
        'titulo': 'Dashboard',
        'total_clientes': total_clientes,
        'total_mascotas': total_mascotas,
        'total_medicamentos': total_medicamentos,
        'total_especies': total_especies,
        'mascotas_por_especie': mascotas_por_especie,
        'clientes_top': clientes_top
    }
    return render(request, 'veterinaria/dashboard.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.view_cliente', login_url='/')
def clientes(request):
    filtro = ClienteFiltro()
    clientes_list = Cliente.objects.all()
    
    if request.method == 'POST':
        filtro = ClienteFiltro(request.POST)
        nombre = request.POST.get('nombre')
        apellido = request.POST.get('apellido')
        rut = request.POST.get('rut')
        
        if nombre:
            clientes_list = clientes_list.filter(nombre__icontains=nombre)
        if apellido:
            clientes_list = clientes_list.filter(apellido__icontains=apellido)
        if rut:
            clientes_list = clientes_list.filter(rut__icontains=rut)
    
    paginator = Paginator(clientes_list, 5)
    page_number = request.GET.get('page')
    clientes = paginator.get_page(page_number)
    
    data = {
        'titulo': 'Lista de Clientes', 
        'clientes': clientes,
        'form': filtro
    }
    return render(request, 'veterinaria/clientes.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.add_cliente', login_url='/')
def crearCliente(request):
    form = ClienteForm()
    data = {
        'titulo': 'Registrar Cliente',
        'form': form,
        'ruta': '/veterinaria/clientes/'
    }
    if request.method == 'POST':
        form = ClienteForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Cliente registrado con éxito')
            return redirect('/veterinaria/clientes')
    return render(request, 'veterinaria/create.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.change_cliente', login_url='/')
def editarCliente(request, rut):
    cliente = get_object_or_404(Cliente, pk=rut)
    
    if request.method == 'POST':
        form = ClienteForm(request.POST, instance=cliente)
        if form.is_valid():
            form.save()
            messages.success(request, 'Cliente editado con éxito')
            return redirect('/veterinaria/clientes')
    else:
        form = ClienteForm(instance=cliente)
    
    data = {
        'titulo': 'Editar Cliente',
        'form': form,
        'ruta': '/veterinaria/clientes/'
    }
    return render(request, 'veterinaria/create.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.delete_cliente', login_url='/')
def eliminarCliente(request, rut):
    cliente = get_object_or_404(Cliente, pk=rut)
    try:
        cliente.delete()
        messages.success(request, 'Cliente eliminado correctamente')
    except RestrictedError:
        messages.error(request, 'No se puede eliminar el cliente porque tiene mascotas asociadas')
    return redirect('/veterinaria/clientes')

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.view_especie', login_url='/')
def especies(request):
    especies_list = Especie.objects.all()
    
    paginator = Paginator(especies_list, 5)
    page_number = request.GET.get('page')
    especies = paginator.get_page(page_number)
    
    data = {'titulo':'Lista de Especies', 'especies':especies}
    return render(request, 'veterinaria/especies.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.add_especie', login_url='/')
def crearEspecie(request):
    form = EspecieForm()
    data = {
        'titulo': 'Registrar Especie',
        'form': form,
        'ruta': '/veterinaria/especies/'
    }
    if request.method == 'POST':
        if request.FILES.get('foto'):
            form = EspecieForm(request.POST, request.FILES)
        else:
            form = EspecieForm(request.POST)
        
        if form.is_valid():
            FileSystemStorage(location='media/especies/')
            form.save()
            messages.success(request, 'Especie registrada con éxito')
            return redirect('/veterinaria/especies')
    return render(request, 'veterinaria/createp.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.change_especie', login_url='/')
def editarEspecie(request, id):
    especie = get_object_or_404(Especie, pk=id)
    form = EspecieForm(instance=especie)
    data = {
        'titulo': 'Editar Especie',
        'form': form,
        'ruta': '/veterinaria/especies/'
    }
    if request.method == 'POST':
        if request.FILES.get('foto'):
            form = EspecieForm(request.POST, request.FILES, instance=especie)
        else:
            form = EspecieForm(request.POST, instance=especie)
        
        if form.is_valid():
            FileSystemStorage(location='media/especies/')
            form.save()
            messages.success(request, 'Especie editada con éxito')
            return redirect('/veterinaria/especies')
    return render(request, 'veterinaria/createp.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.delete_especie', login_url='/')
def eliminarEspecie(request, id):
    especie = get_object_or_404(Especie, pk=id)
    try:
        if especie.foto:
            especie.foto.delete()
        especie.delete()
        messages.success(request, 'Especie eliminada correctamente')
    except RestrictedError:
        messages.error(request, 'No se puede eliminar la especie porque hay mascotas o medicamentos asociados')
    return redirect('/veterinaria/especies')

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.view_mascota', login_url='/')
def mascotas(request):
    mascotas_list = Mascota.objects.all()
    
    paginator = Paginator(mascotas_list, 5)
    page_number = request.GET.get('page')
    mascotas = paginator.get_page(page_number)
    
    data = {
        'titulo': 'Gestión de Mascotas',
        'mascotas': mascotas
    }
    return render(request, 'veterinaria/mascotas.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.add_mascota', login_url='/')
def crearMascota(request):
    form = MascotaForm()
    data = {
        'titulo': 'Registrar Mascota',
        'form': form,
        'ruta': '/veterinaria/mascotas/'
    }
    if request.method == 'POST':
        form = MascotaForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Mascota registrada con éxito')
            return redirect('/veterinaria/mascotas')
        else:
            messages.error(request, 'Error al registrar la mascota')
    return render(request, 'veterinaria/create.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.change_mascota', login_url='/')
def editarMascota(request, id):
    mascota = get_object_or_404(Mascota, pk=id)
    form = MascotaForm(instance=mascota)
    data = {
        'titulo': 'Editar Mascota',
        'form': form,
        'ruta': '/veterinaria/mascotas/'
    }
    if request.method == 'POST':
        form = MascotaForm(request.POST, instance=mascota)
        if form.is_valid():
            form.save()
            messages.success(request, 'Mascota editada con éxito')
            return redirect('/veterinaria/mascotas')
    return render(request, 'veterinaria/create.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.delete_mascota', login_url='/')
def eliminarMascota(request, id):
    mascota = get_object_or_404(Mascota, pk=id)
    mascota.delete()
    messages.success(request, 'Mascota eliminada correctamente')
    return redirect('/veterinaria/mascotas')

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.view_medicamento', login_url='/')
def medicamentos(request):
    filtro = MedicamentoFiltro()
    medicamentos_list = Medicamento.objects.all()
    
    if request.method == 'POST':
        filtro = MedicamentoFiltro(request.POST)
        nombre = request.POST.get('nombre')
        marca = request.POST.get('marca')
        especie = request.POST.get('especie')
        
        if nombre:
            medicamentos_list = medicamentos_list.filter(nombre__icontains=nombre)
        if marca:
            medicamentos_list = medicamentos_list.filter(marca__icontains=marca)
        if especie:
            medicamentos_list = medicamentos_list.filter(especie__id=especie)
    
    paginator = Paginator(medicamentos_list, 5)
    page_number = request.GET.get('page')
    medicamentos = paginator.get_page(page_number)
    
    data = {
        'titulo': 'Gestión de Medicamentos',
        'medicamentos': medicamentos,
        'form': filtro
    }
    return render(request, 'veterinaria/medicamentos.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.add_medicamento', login_url='/')
def crearMedicamento(request):
    form = MedicamentoForm()
    data = {
        'titulo': 'Registrar Medicamento',
        'form': form,
        'ruta': '/veterinaria/medicamentos/'
    }
    if request.method == 'POST':
        if request.FILES.get('foto'):
            form = MedicamentoForm(request.POST, request.FILES)
        else:
            form = MedicamentoForm(request.POST)
        
        if form.is_valid():
            FileSystemStorage(location='media/medicamentos/')
            form.save()
            messages.success(request, 'Medicamento registrado con éxito')
            return redirect('/veterinaria/medicamentos')
        else:
            messages.error(request, 'Error al registrar el medicamento')
    return render(request, 'veterinaria/createp.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.change_medicamento', login_url='/')
def editarMedicamento(request, id):
    medicamento = get_object_or_404(Medicamento, pk=id)
    form = MedicamentoForm(instance=medicamento)
    data = {
        'titulo': 'Editar Medicamento',
        'form': form,
        'ruta': '/veterinaria/medicamentos/'
    }
    if request.method == 'POST':
        if request.FILES.get('foto'):
            form = MedicamentoForm(request.POST, request.FILES, instance=medicamento)
        else:
            form = MedicamentoForm(request.POST, instance=medicamento)
        
        if form.is_valid():
            FileSystemStorage(location='media/medicamentos/')
            form.save()
            messages.success(request, 'Medicamento editado con éxito')
            return redirect('/veterinaria/medicamentos')
    return render(request, 'veterinaria/createp.html', data)

@never_cache
@login_required(login_url='/accounts/login')
@permission_required('pobleteApp.delete_medicamento', login_url='/')
def eliminarMedicamento(request, id):
    medicamento = get_object_or_404(Medicamento, pk=id)
    if medicamento.foto:
        medicamento.foto.delete()
    medicamento.delete()
    messages.success(request, 'Medicamento eliminado correctamente')
    return redirect('/veterinaria/medicamentos')

def registro(request):
    if request.method == 'POST':
        form = RegistroForm(request.POST)
        if form.is_valid():
            user = form.save()
            
            try:
                grupo_veterinario = Group.objects.get(name='Veterinario')
                user.groups.add(grupo_veterinario)
            except Group.DoesNotExist:
                messages.warning(request, 'El grupo "Veterinario" no existe. Contacta al administrador.')
            
            messages.success(request, f'Usuario {user.username} registrado exitosamente. Ahora puedes iniciar sesión.')
            return redirect('/accounts/login')
        else:
            messages.error(request, 'Error en el formulario. Verifica los datos.')
    else:
        form = RegistroForm()
    
    data = {
        'form': form,
        'titulo': 'Registro de Usuario'
    }
    return render(request, 'registration/registro.html', data)

@never_cache
@login_required(login_url='/accounts/login')
def exportar_clientes_excel(request):
    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename=clientes.xls'
    
    libro = xlwt.Workbook(encoding='utf-8')
    hoja = libro.add_sheet('Clientes')
    
    columnas = ['RUT', 'Nombre', 'Apellido', 'Edad', 'Email', 'Teléfono', 'Dirección']
    estilo_encabezado = xlwt.easyxf('font: bold 1')
    
    for col, titulo in enumerate(columnas):
        hoja.write(0, col, titulo, estilo_encabezado)
    
    nombre = request.GET.get('nombre', '0')
    apellido = request.GET.get('apellido', '0')
    rut = request.GET.get('rut', '0')
    
    clientes = Cliente.objects.all()
    
    if nombre != '0' and nombre.strip() != '':
        clientes = clientes.filter(nombre__icontains=nombre)
    if apellido != '0' and apellido.strip() != '':
        clientes = clientes.filter(apellido__icontains=apellido)
    if rut != '0' and rut.strip() != '':
        clientes = clientes.filter(rut__icontains=rut)
    
    fila = 1
    for c in clientes:
        hoja.write(fila, 0, c.rut)
        hoja.write(fila, 1, c.nombre)
        hoja.write(fila, 2, c.apellido)
        hoja.write(fila, 3, str(c.edad) if c.edad else '')
        hoja.write(fila, 4, c.email)
        hoja.write(fila, 5, c.telefono)
        hoja.write(fila, 6, c.direccion or '')
        fila += 1
    
    libro.save(response)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_clientes_pdf(request):
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = 'attachment; filename="clientes.pdf"'
    
    buffer = BytesIO()
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    elementos = []

    nombre = request.GET.get('nombre', '0')
    apellido = request.GET.get('apellido', '0')
    rut = request.GET.get('rut', '0')
    
    clientes = Cliente.objects.all()
    
    if nombre != '0' and nombre.strip() != '':
        clientes = clientes.filter(nombre__icontains=nombre)
    if apellido != '0' and apellido.strip() != '':
        clientes = clientes.filter(apellido__icontains=apellido)
    if rut != '0' and rut.strip() != '':
        clientes = clientes.filter(rut__icontains=rut)

    datos = [['RUT', 'Nombre', 'Apellido', 'Edad', 'Email', 'Teléfono']]
    
    for c in clientes:
        datos.append([
            c.rut,
            c.nombre,
            c.apellido,
            str(c.edad) if c.edad else '',
            c.email,
            c.telefono
        ])

    tabla = Table(datos)
    elementos.append(tabla)

    doc.build(elementos)

    pdf = buffer.getvalue()
    buffer.close()
    response.write(pdf)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_especies_excel(request):
    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename=especies.xls'
    
    libro = xlwt.Workbook(encoding='utf-8')
    hoja = libro.add_sheet('Especies')
    
    columnas = ['ID', 'Nombre']
    estilo_encabezado = xlwt.easyxf('font: bold 1')
    
    for col, titulo in enumerate(columnas):
        hoja.write(0, col, titulo, estilo_encabezado)
    
    especies = Especie.objects.all()
    fila = 1
    for e in especies:
        hoja.write(fila, 0, e.id)
        hoja.write(fila, 1, e.nombre)
        fila += 1
    
    libro.save(response)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_especies_pdf(request):
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = 'attachment; filename="especies.pdf"'
    
    buffer = BytesIO()
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    elementos = []

    datos = [['ID', 'Nombre de Especie']]
    
    for e in Especie.objects.all():
        datos.append([str(e.id), e.nombre])

    tabla = Table(datos)
    elementos.append(tabla)

    doc.build(elementos)

    pdf = buffer.getvalue()
    buffer.close()
    response.write(pdf)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_mascotas_excel(request):
    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename=mascotas.xls'
    
    libro = xlwt.Workbook(encoding='utf-8')
    hoja = libro.add_sheet('Mascotas')
    
    columnas = ['Código', 'Nombre', 'Dueño', 'Edad', 'Especie', 'Peso (kg)', 'Descripción']
    estilo_encabezado = xlwt.easyxf('font: bold 1')
    
    for col, titulo in enumerate(columnas):
        hoja.write(0, col, titulo, estilo_encabezado)
    
    mascotas = Mascota.objects.all()
    fila = 1
    for m in mascotas:
        hoja.write(fila, 0, m.codigo)
        hoja.write(fila, 1, m.nombre)
        hoja.write(fila, 2, f"{m.dueño.nombre} {m.dueño.apellido}")
        hoja.write(fila, 3, str(m.edad))
        hoja.write(fila, 4, str(m.especie))
        hoja.write(fila, 5, str(m.peso_kg))
        hoja.write(fila, 6, m.descripcion or '')
        fila += 1
    
    libro.save(response)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_mascotas_pdf(request):
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = 'attachment; filename="mascotas.pdf"'
    
    buffer = BytesIO()
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    elementos = []

    datos = [['Código', 'Nombre', 'Dueño', 'Edad', 'Especie', 'Peso (kg)']]
    
    for m in Mascota.objects.all():
        datos.append([
            str(m.codigo),
            m.nombre,
            f"{m.dueño.nombre} {m.dueño.apellido}",
            f"{m.edad} años",
            str(m.especie),
            str(m.peso_kg)
        ])

    tabla = Table(datos)
    elementos.append(tabla)

    doc.build(elementos)

    pdf = buffer.getvalue()
    buffer.close()
    response.write(pdf)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_medicamentos_excel(request):
    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename=medicamentos.xls'

    libro = xlwt.Workbook(encoding='utf-8')
    hoja = libro.add_sheet('Medicamentos')

    columnas = ['Código', 'Nombre', 'Marca', 'Especie', 'Edad Mínima', 'F. Emisión', 'F. Vencimiento']
    estilo_encabezado = xlwt.easyxf('font: bold 1')

    for col, titulo in enumerate(columnas):
        hoja.write(0, col, titulo, estilo_encabezado)

    nombre = request.GET.get('nombre', '0')
    marca = request.GET.get('marca', '0')
    especie = request.GET.get('especie', '0')

    medicamentos = Medicamento.objects.all()

    if nombre != '0' and nombre.strip() != '':
        medicamentos = medicamentos.filter(nombre__icontains=nombre)
    if marca != '0' and marca.strip() != '':
        medicamentos = medicamentos.filter(marca__icontains=marca)
    if especie != '0' and especie.strip() != '':
        medicamentos = medicamentos.filter(especie__id=especie)

    fila = 1
    for med in medicamentos:
        hoja.write(fila, 0, med.codigo)
        hoja.write(fila, 1, med.nombre)
        hoja.write(fila, 2, med.marca)
        hoja.write(fila, 3, str(med.especie))
        hoja.write(fila, 4, str(med.edad_minima))
        hoja.write(fila, 5, str(med.fecha_emision))
        hoja.write(fila, 6, str(med.fecha_vencimiento))
        fila += 1

    libro.save(response)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def exportar_medicamentos_pdf(request):
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = 'attachment; filename="medicamentos.pdf"'
    
    buffer = BytesIO()
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    elementos = []

    nombre = request.GET.get('nombre', '0')
    marca = request.GET.get('marca', '0')
    especie = request.GET.get('especie', '0')

    medicamentos = Medicamento.objects.all()

    if nombre != '0' and nombre.strip() != '':
        medicamentos = medicamentos.filter(nombre__icontains=nombre)
    if marca != '0' and marca.strip() != '':
        medicamentos = medicamentos.filter(marca__icontains=marca)
    if especie != '0' and especie.strip() != '':
        medicamentos = medicamentos.filter(especie__id=especie)

    datos = [['Código', 'Nombre', 'Marca', 'Especie', 'Edad Mín.', 'F. Emisión', 'F. Venc.']]

    for med in medicamentos:
        datos.append([
            str(med.codigo),
            med.nombre,
            med.marca,
            str(med.especie),
            f"{med.edad_minima} años",
            str(med.fecha_emision),
            str(med.fecha_vencimiento)
        ])

    tabla = Table(datos)
    elementos.append(tabla)

    doc.build(elementos)

    pdf = buffer.getvalue()
    buffer.close()
    response.write(pdf)
    return response

@never_cache
@login_required(login_url='/accounts/login')
def api_mascotas_por_especie(request):
    mascotas_por_especie = Mascota.objects.values('especie__nombre').annotate(
        total=Count('codigo')
    ).order_by('-total')
    
    data = {
        'especies': [item['especie__nombre'] for item in mascotas_por_especie],
        'cantidades': [item['total'] for item in mascotas_por_especie]
    }
    return JsonResponse(data)