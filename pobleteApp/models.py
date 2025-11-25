from django.db import models

class Cliente(models.Model):
    rut = models.CharField(max_length=12, primary_key=True)
    nombre = models.CharField(max_length=50)
    apellido = models.CharField(max_length=50)
    edad = models.IntegerField(null=True, blank=True)
    email = models.EmailField()
    telefono = models.CharField(max_length=15)
    direccion = models.CharField(max_length=100, null=True)
    
    def __str__(self):
        return f"{self.nombre} {self.apellido}"
    
    class Meta:
        db_table = 'cliente'

class Especie(models.Model):
    nombre = models.CharField(max_length=30)
    foto = models.ImageField(upload_to='especies', null=True)
    
    def __str__(self):
        return self.nombre
    
    class Meta:
        db_table = 'especie'

class Mascota(models.Model):
    codigo = models.AutoField(primary_key=True)
    nombre = models.CharField(max_length=50)
    dueño = models.ForeignKey(Cliente, on_delete=models.CASCADE, related_name='mascotas')
    edad = models.IntegerField()
    especie = models.ForeignKey(Especie, on_delete=models.RESTRICT)
    descripcion = models.TextField(max_length=300, null=True, help_text='Condición especial o historial médico')
    peso_kg = models.DecimalField(max_digits=5, decimal_places=2, help_text='Peso en kg al momento de la atención')
    
    def __str__(self):
        return f"{self.nombre} ({self.especie})"
    
    class Meta:
        db_table = 'mascota'

class Medicamento(models.Model):
    codigo = models.IntegerField(primary_key=True)
    nombre = models.CharField(max_length=100)
    marca = models.CharField(max_length=50)
    especie = models.ForeignKey(Especie, on_delete=models.RESTRICT)
    edad_minima = models.IntegerField(help_text='Edad mínima recomendada')
    fecha_emision = models.DateField()
    fecha_vencimiento = models.DateField()
    descripcion = models.TextField(max_length=300, null=True)
    foto = models.ImageField(upload_to='medicamentos', null=True)
    
    def __str__(self):
        return f"{self.nombre} - {self.marca}"
    
    class Meta:
        db_table = 'medicamento'