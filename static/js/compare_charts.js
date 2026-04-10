document.addEventListener("DOMContentLoaded", () => {
    const container = document.getElementById("modelData");

    const rfAccuracy = parseFloat(container.dataset.rfAccuracy);
    const knnAccuracy = parseFloat(container.dataset.knnAccuracy);
    const rfTraining = parseFloat(container.dataset.rfTraining) * 1000; // ms
    const rfPrediction = parseFloat(container.dataset.rfPrediction) * 1000;
    const knnTraining = parseFloat(container.dataset.knnTraining) * 1000; // ms
    const knnPrediction = parseFloat(container.dataset.knnPrediction) * 1000;

    // Accuracy Chart
    new Chart(document.getElementById("accuracyChart"), {
        type: 'bar',
        data: {
            labels: ["Random Forest", "KNN"],
            datasets: [{
                label: "Accuracy (%)",
                data: [rfAccuracy * 100, knnAccuracy * 100],
                backgroundColor: ["#007bff", "#28a745"]
            }]
        },
        options: { responsive: true, plugins: { legend: { display: false } } }
    });

    // Correct vs Incorrect
    new Chart(document.getElementById("correctIncorrectChart"), {
        type: 'bar',
        data: {
            labels: ["Correct (%)", "Incorrect (%)"],
            datasets: [
                { label: "Random Forest", data: [rfAccuracy*100, (1-rfAccuracy)*100], backgroundColor: "#007bff" },
                { label: "KNN", data: [knnAccuracy*100, (1-knnAccuracy)*100], backgroundColor: "#28a745" }
            ]
        },
        options: { responsive: true }
    });

    // Time Efficiency
    new Chart(document.getElementById("timeChart"), {
        type: 'bar',
        data: {
            labels: ["Training Time (ms)", "Prediction Time (ms)"],
            datasets: [
                { label: "Random Forest", data: [rfTraining, rfPrediction], backgroundColor: "#007bff" },
                { label: "KNN", data: [knnTraining, knnPrediction], backgroundColor: "#28a745" }
            ]
        },
        options: { responsive: true }
    });
});
