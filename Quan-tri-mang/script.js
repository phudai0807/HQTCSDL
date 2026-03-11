const API_URL = 'http://localhost:8081/api/sql/execute';

const executeBtn = document.getElementById('executeBtn');
const resetBtn = document.getElementById('resetBtn');
const sqlInput = document.getElementById('sqlInput');
const resultHead = document.getElementById('resultHead');
const resultBody = document.getElementById('resultBody');
const loadingDiv = document.getElementById('loading');
const tableContainer = document.getElementById('tableContainer');

executeBtn.addEventListener('click', async function() {
    const query = sqlInput.value.trim();

    if (!query) {
        resultHead.innerHTML = '';
        resultBody.innerHTML = `
            <tr>
                <td style="text-align: center; color: #d32f2f; padding: 20px; font-weight: bold;">
                    ⚠️ Vui lòng nhập câu lệnh SQL trước khi thực thi!
                </td>
            </tr>
        `;
        return;
    }

    const upperQuery = query.toUpperCase();

    if (upperQuery.includes('DROP') || upperQuery.includes('DELETE') || upperQuery.includes('UPDATE') || upperQuery.includes('INSERT') || upperQuery.includes('ALTER')) {
        resultHead.innerHTML = '';
        resultBody.innerHTML = `
            <tr>
                <td style="text-align: center; color: #d32f2f; padding: 20px; font-weight: bold; background-color: #fee2e2;">
                    ❌ LỖI: Câu lệnh không phù hợp! Hệ thống chỉ hỗ trợ truy vấn bằng lệnh SELECT.
                </td>
            </tr>
        `;
        return;
    }

    executeBtn.disabled = true;
    tableContainer.style.display = 'none';
    loadingDiv.style.display = 'block';

    try {
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ query: query })
        });

        const responseData = await response.json();

        if (!response.ok) {
            throw new Error(responseData.message || responseData.error || 'Lỗi thực thi từ SQL Server');
        }

        let dataList = responseData.data || responseData.results || responseData.rows || responseData;

        if (!Array.isArray(dataList)) {
            dataList = [dataList];
        }

        buildDynamicTable(dataList);

    } catch (error) {
        resultHead.innerHTML = '';
        resultBody.innerHTML = `
            <tr>
                <td style="text-align: center; color: #d32f2f; padding: 20px; font-weight: bold; background-color: #fee2e2;">
                    ❌ GIAO TIẾP THẤT BẠI: ${error.message}
                </td>
            </tr>
        `;
    } finally {
        loadingDiv.style.display = 'none';
        tableContainer.style.display = 'block';
        executeBtn.disabled = false;
    }
});

resetBtn.addEventListener('click', function() {
    sqlInput.value = '';
    resultHead.innerHTML = '';
    resultBody.innerHTML = `
        <tr>
            <td style="text-align: center; color: #888; padding: 20px;">
                Chưa có dữ liệu. Hãy nhập lệnh SQL và nhấn Thực thi.
            </td>
        </tr>
    `;
    sqlInput.focus();
});

function buildDynamicTable(data) {
    resultHead.innerHTML = '';
    resultBody.innerHTML = '';

    if (!data || data.length === 0 || Object.keys(data[0]).length === 0) {
        resultBody.innerHTML = '<tr><td style="text-align:center;">Truy vấn thành công nhưng không có bản ghi nào.</td></tr>';
        return;
    }

    const columns = Object.keys(data[0]);

    const trHead = document.createElement('tr');
    columns.forEach(col => {
        const th = document.createElement('th');
        th.textContent = col;
        trHead.appendChild(th);
    });
    resultHead.appendChild(trHead);

    data.forEach(row => {
        const tr = document.createElement('tr');
        columns.forEach(col => {
            const td = document.createElement('td');
            let cellValue = row[col];

            if (cellValue === null || cellValue === undefined) {
                cellValue = '<span style="color: #999; font-style: italic;">N/A</span>';
            }

            td.innerHTML = cellValue;

            if (col.toLowerCase().includes('trạng thái') || col.toLowerCase().includes('status')) {
                if(cellValue === 'Up') td.classList.add('status-up');
                if(cellValue === 'Down') td.classList.add('status-down');
            }

            tr.appendChild(td);
        });
        resultBody.appendChild(tr);
    });
}