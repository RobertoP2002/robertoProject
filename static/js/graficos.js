document.addEventListener('DOMContentLoaded', function() {
    fetch('/veterinaria/api/mascotas-por-especie/')
        .then(response => response.json())
        .then(data => {
            crearGrafico(data.especies, data.cantidades);
        })
        .catch(error => console.error('Error al cargar datos del gráfico:', error));
});

function crearGrafico(especies, cantidades) {
    const colores = [
        'rgba(255, 99, 132, 0.9)',   
        'rgba(54, 162, 235, 0.9)',   
        'rgba(255, 206, 86, 0.9)',  
        'rgba(75, 192, 192, 0.9)',   
        'rgba(153, 102, 255, 0.9)',  
        'rgba(255, 159, 64, 0.9)',   
        'rgba(46, 204, 113, 0.9)',   
        'rgba(241, 196, 15, 0.9)',   
        'rgba(52, 152, 219, 0.9)',   
        'rgba(231, 76, 60, 0.9)',    
    ];

    const coloresBorde = [
        'rgba(255, 99, 132, 1)',
        'rgba(54, 162, 235, 1)',
        'rgba(255, 206, 86, 1)',
        'rgba(75, 192, 192, 1)',
        'rgba(153, 102, 255, 1)',
        'rgba(255, 159, 64, 1)',
        'rgba(46, 204, 113, 1)',
        'rgba(241, 196, 15, 1)',
        'rgba(52, 152, 219, 1)',
        'rgba(231, 76, 60, 1)',
    ];

    const total = cantidades.reduce((a, b) => a + b, 0);
    const ctx = document.getElementById('mascotasChart').getContext('2d');
    
    const mascotasChart = new Chart(ctx, {
        type: 'pie',
        data: {
            labels: especies,
            datasets: [{
                label: 'Cantidad de Mascotas',
                data: cantidades,
                backgroundColor: colores.slice(0, especies.length),
                borderColor: coloresBorde.slice(0, especies.length),
                borderWidth: 3,
                hoverOffset: 15,
                hoverBorderWidth: 4
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: {
                    display: true,
                    position: 'bottom',
                    labels: {
                        font: {
                            size: 14,
                            weight: 'bold',
                            family: "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif"
                        },
                        padding: 20,
                        boxWidth: 20,
                        boxHeight: 20,
                        generateLabels: function(chart) {
                            const data = chart.data;
                            return data.labels.map((label, i) => {
                                const value = data.datasets[0].data[i];
                                const porcentaje = ((value / total) * 100).toFixed(1);
                                return {
                                    text: `${label}: ${value} (${porcentaje}%)`,
                                    fillStyle: data.datasets[0].backgroundColor[i],
                                    strokeStyle: data.datasets[0].borderColor[i],
                                    lineWidth: 2,
                                    hidden: false,
                                    index: i
                                };
                            });
                        }
                    }
                },
                tooltip: {
                    backgroundColor: 'rgba(0, 0, 0, 0.85)',
                    titleColor: '#fff',
                    bodyColor: '#fff',
                    padding: 15,
                    titleFont: {
                        size: 16,
                        weight: 'bold'
                    },
                    bodyFont: {
                        size: 14
                    },
                    borderColor: '#fff',
                    borderWidth: 2,
                    displayColors: true,
                    boxWidth: 15,
                    boxHeight: 15,
                    boxPadding: 5,
                    callbacks: {
                        title: function(context) {
                            return context[0].label;
                        },
                        label: function(context) {
                            const value = context.parsed;
                            const porcentaje = ((value / total) * 100).toFixed(1);
                            return [
                                ` Cantidad: ${value} mascota${value !== 1 ? 's' : ''}`,
                                ` Porcentaje: ${porcentaje}%`
                            ];
                        }
                    }
                }
            },
            animation: {
                animateRotate: true,
                animateScale: true,
                duration: 2000,
                easing: 'easeInOutQuart'
            },
            layout: {
                padding: {
                    top: 20,
                    bottom: 20,
                    left: 20,
                    right: 20
                }
            }
        }
    });
}