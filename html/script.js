const C = 175;

function set(el, v) {
    const o = C - (v / 100) * C;
    el.style.strokeDashoffset = o;
}

window.addEventListener("message", e => {
    const d = e.data;

    if (d.action === "player") {
        document.querySelector(".cash span").innerText =
            "$" + d.cash.toLocaleString();

        document.querySelector(".bank span").innerText =
            "$" + d.bank.toLocaleString();

        document.querySelector("#job span").innerText = d.job;
    }

    if (d.action === "status") {
        set(document.querySelector(".health .progress"), d.health);
        set(document.querySelector(".armor .progress"), d.armor);
        set(document.querySelector(".stamina .progress"), d.stamina);
    }

    if (d.action === "needs") {
        set(document.querySelector(".hunger .progress"), d.hunger);
        set(document.querySelector(".thirst .progress"), d.thirst);
    }

    if (d.action === "vehicle") {
        const v = document.getElementById("vehicle");
        if (d.show) {
            v.style.display = "block";
            document.getElementById("speed").innerText = d.speed + " km/h";
            document.getElementById("fuel").innerText = d.fuel + "%";
        } else {
            v.style.display = "none";
        }
    }
});
