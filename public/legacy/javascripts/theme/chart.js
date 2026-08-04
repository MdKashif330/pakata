var config = {
    type: 'line',
    data: {
        labels: ['January', 'February', 'March'],
        datasets: [{
            label: 'Product',
            backgroundColor: 'red',
            borderColor: 'red',
            data: [10, 50, 40],
            fill: false,
        }]
    },
    options: {
        responsive: true,
        title: {
            display: true,
            text: 'Total is 25 orders from Oct 25,2017 - Nov 8, 2017'
        },
        scales: {
            yAxes: [{
                ticks: {
                    min: 10,
                    max: 50
                }
            }]
        }
    }
};

window.onload = function() {
    let line_graph = document.getElementById('line-chart')
    if(line_graph){
        let ctx = line_graph.getContext('2d');
        window.myLine = new Chart(ctx, config);

    }
    let pie_graph = document.getElementById('pie-chart')
    if(pie_graph){
        let Piectx = pie_graph.getContext('2d');
        window.myPie = new Chart(Piectx, configPieChart);

    }
};

var randomScalingFactor = function() {
    return Math.round(Math.random() * 100);
};

var configPieChart = {
    type: 'pie',
    data: {
        datasets: [{
            data: [
                randomScalingFactor(),
                randomScalingFactor(),
                randomScalingFactor(),
            ],
            backgroundColor: [
                '#b1cc43',
                '#cc9043',
                '#0099cc',
            ],
            label: 'Dataset 1'
        }],
        labels: [
            'Marshall Kilburn Portable',
            'Unero Military Classical',
            'Sleeve Linened  Blend',
        ]
    },
    options: {
        responsive: true
    }
};

// window.onload = function() {
//
// };




