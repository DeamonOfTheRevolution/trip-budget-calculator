(function () {
    const form = document.getElementById('budget-form');
    const totalNode = document.getElementById('total');
    const detailsNode = document.getElementById('details');
   
    function formatRubles(value) {
      return new Intl.NumberFormat('ru-RU').format(value) + ' ₽';
    }
   
    function calculateBudget(days, dailyCost, transportCost) {
      return days * dailyCost + transportCost;
    }
   
    form.addEventListener('submit', function (event) {
      event.preventDefault();
   
      const days = Number(document.getElementById('days').value);
      const daily = Number(document.getElementById('daily').value);
      const transport = Number(document.getElementById('transport').value);
   
      if (!Number.isInteger(days) || days < 1 || daily < 0 || transport < 0) {
        totalNode.textContent = 'Проверьте значения';
        detailsNode.textContent = 'Количество дней должно быть целым положительным числом.';
        return;
      }
   
      const dailyTotal = days * daily;
      const total = calculateBudget(days, daily, transport);
      totalNode.textContent = formatRubles(total);
      detailsNode.textContent =
        'Расходы за ' + days + ' дн.: ' + formatRubles(dailyTotal) +
        ' · Транспорт: ' + formatRubles(transport);
    });
  })();
  