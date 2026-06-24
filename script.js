document.addEventListener("DOMContentLoaded", function () {
    const pageId = document.body.dataset.page || "home";

    loadXMLContent(pageId);
    setupMouseBackground();
    markActiveNavigation(pageId);
    setupNavigationScroll();
});

async function loadXMLContent(pageId) {
    try {
        const xmlResponse = await fetch("data.xml");
        const xslResponse = await fetch("page.xsl");

        if (!xmlResponse.ok || !xslResponse.ok) {
            throw new Error("XML or XSL file cannot be loaded");
        }

        const xmlText = await xmlResponse.text();
        const xslText = await xslResponse.text();

        const parser = new DOMParser();
        const xml = parser.parseFromString(xmlText, "application/xml");
        const xsl = parser.parseFromString(xslText, "application/xml");

        if (xml.querySelector("parsererror") || xsl.querySelector("parsererror")) {
            throw new Error("XML or XSL parse error");
        }

        const processor = new XSLTProcessor();
        processor.importStylesheet(xsl);
        processor.setParameter(null, "pageId", pageId);

        const resultDocument = processor.transformToFragment(xml, document);

        const content = document.getElementById("content");
        content.innerHTML = "";
        content.appendChild(resultDocument);

        revealOnScroll();
        addCodeLabels();
    } catch (error) {
        console.error("XML/XSLT loading error:", error);
        document.getElementById("content").innerHTML = `
            <section class="page-header">
                <h1>Error Loading XML Content</h1>
                <p>Please run this website using Live Server instead of opening the HTML file directly.</p>
            </section>
        `;
    }
}

function markActiveNavigation(pageId) {
    const links = document.querySelectorAll(".museum-nav a");

    links.forEach(function (link) {
        const href = link.getAttribute("href") || "";
        const targetPage = pageId === "home" ? "index.html" : `${pageId}.html`;

        if (href === targetPage) {
            link.classList.add("active");
        }
    });
}

function setupMouseBackground() {
    document.addEventListener("mousemove", function (e) {
        const x = e.clientX / window.innerWidth;
        const y = e.clientY / window.innerHeight;

        document.documentElement.style.setProperty("--mouse-x", `${x * 100}%`);
        document.documentElement.style.setProperty("--mouse-y", `${y * 100}%`);
    });
}

function setupNavigationScroll() {
    const nav = document.querySelector(".museum-nav");
    if (!nav) return;

    function updateNav() {
        if (window.scrollY > 30) {
            nav.classList.add("scrolled");
        } else {
            nav.classList.remove("scrolled");
        }
    }

    updateNav();
    window.addEventListener("scroll", updateNav);
}

function addCodeLabels() {
    document.querySelectorAll(".code-card").forEach(function (card) {
        card.addEventListener("mousemove", function (event) {
            const rect = card.getBoundingClientRect();
            const x = ((event.clientX - rect.left) / rect.width) * 100;
            const y = ((event.clientY - rect.top) / rect.height) * 100;
            card.style.setProperty("--card-x", `${x}%`);
            card.style.setProperty("--card-y", `${y}%`);
        });
    });
}

function revealOnScroll() {
    const revealElements = document.querySelectorAll(`
        .museum-card,
        .compare-card,
        .info-card,
        .page-header,
        .highlight-card,
        .code-card,
        .choice-card,
        .flow-step,
        .risk-lab,
        .metric-card,
        .usecase-card,
        .decision-card,
        .insight-card,
        .requirement-card,
        .analysis-card,
        .reference-card,
        .progress-card,
        .hero-panel,
        .floating-code-card,
        .table-card
    `);

    const observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add("show");
            }
        });
    }, {
        threshold: 0.12
    });

    revealElements.forEach(function (element, index) {
        element.classList.add("reveal");
        element.style.transitionDelay = `${Math.min(index % 6, 5) * 0.04}s`;
        observer.observe(element);
    });
}
