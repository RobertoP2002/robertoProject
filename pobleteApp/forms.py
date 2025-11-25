from django import forms
from pobleteApp.models import Cliente, Especie, Mascota, Medicamento
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User

class ClienteForm(forms.ModelForm):
    class Meta:
        model = Cliente
        fields = '__all__'
        widgets = {
            'rut': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Ej: 12345678-9'}),
            'nombre': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Nombre'}),
            'apellido': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Apellido'}),
            'edad': forms.NumberInput(attrs={'class':'form-control', 'placeholder':'Edad'}),
            'email': forms.EmailInput(attrs={'class':'form-control', 'placeholder':'correo@ejemplo.com'}),
            'telefono': forms.TextInput(attrs={'class':'form-control', 'placeholder':'+56 9 1234 5678'}),
            'direccion': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Dirección completa'})
        }

class EspecieForm(forms.ModelForm):
    class Meta:
        model = Especie
        fields = '__all__'
        widgets = {
            'nombre': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Ej: Perro, Gato, Hurón'}),
            'foto': forms.FileInput(attrs={'class':'form-control', 'accept':'image/*'})
        }

class MascotaForm(forms.ModelForm):
    class Meta:
        model = Mascota
        fields = ['nombre', 'dueño', 'edad', 'especie', 'descripcion', 'peso_kg']
        widgets = {
            'nombre': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Nombre de la mascota'}),
            'dueño': forms.Select(attrs={'class':'form-select'}),
            'edad': forms.NumberInput(attrs={'class':'form-control', 'placeholder':'Edad en años'}),
            'especie': forms.Select(attrs={'class':'form-select'}),
            'descripcion': forms.Textarea(attrs={'class':'form-control', 'rows':3, 'placeholder':'Historial médico o condiciones especiales'}),
            'peso_kg': forms.NumberInput(attrs={'class':'form-control', 'placeholder':'Peso en kilogramos', 'step':'0.01'})
        }

class MedicamentoForm(forms.ModelForm):
    class Meta:
        model = Medicamento
        fields = ['codigo', 'nombre', 'marca', 'especie', 'edad_minima', 'fecha_emision', 'fecha_vencimiento', 'descripcion', 'foto']
        widgets = {
            'codigo': forms.NumberInput(attrs={'class':'form-control', 'placeholder':'Código del medicamento'}),
            'nombre': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Nombre del medicamento'}),
            'marca': forms.TextInput(attrs={'class':'form-control', 'placeholder':'Marca del laboratorio'}),
            'especie': forms.Select(attrs={'class':'form-select'}),
            'edad_minima': forms.NumberInput(attrs={'class':'form-control', 'placeholder':'Edad mínima recomendada'}),
            'fecha_emision': forms.DateInput(attrs={'class':'form-control', 'type':'date'}),
            'fecha_vencimiento': forms.DateInput(attrs={'class':'form-control', 'type':'date'}),
            'descripcion': forms.Textarea(attrs={'class':'form-control', 'rows':3, 'placeholder':'Indicaciones y contraindicaciones'}),
            'foto': forms.FileInput(attrs={'class':'form-control', 'accept':'image/*'})
        }

class MedicamentoFiltro(forms.Form):
        nombre = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Buscar por nombre'
        })
    )
    
        marca = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Buscar por marca'
        })
    )
    
        especie = forms.ModelChoiceField(
        queryset=Especie.objects.all().order_by('nombre'),
        empty_label='Todas las especies',
        required=False,
        widget=forms.Select(attrs={'class': 'form-select'})
    )
        
class RegistroForm(UserCreationForm):
    email = forms.EmailField(required=True, widget=forms.EmailInput(attrs={
        'class': 'form-control',
        'placeholder': 'correo@ejemplo.com'
    }))
    
    class Meta:
        model = User
        fields = ['username', 'email', 'password1', 'password2']
        widgets = {
            'username': forms.TextInput(attrs={
                'class': 'form-control',
                'placeholder': 'Nombre de usuario'
            })
        }
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['password1'].widget.attrs.update({
            'class': 'form-control',
            'placeholder': 'Contraseña'
        })
        self.fields['password2'].widget.attrs.update({
            'class': 'form-control',
            'placeholder': 'Confirmar contraseña'
        })

class ClienteFiltro(forms.Form):
    nombre = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Buscar por nombre'
        })
    )
    
    apellido = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Buscar por apellido'
        })
    )
    
    rut = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Buscar por RUT'
        })
    )