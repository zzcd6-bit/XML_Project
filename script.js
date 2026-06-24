document.addEventListener("DOMContentLoaded", function () {
    const pageId = document.body.dataset.page || "home";

    loadXMLContent(pageId);
    setupMouseBackground();
});

async function loadXMLContent(pageId) {
    try {
        const xmlResponse = await fetch("data.xml");
        const xslResponse = await fetch("page.xsl");

        const xmlText = await xmlResponse.text();
        const xslText = await xslResponse.text();

        const parser = new DOMParser();
        const xml = parser.parseFromString(xmlText, "application/xml");
        const xsl = parser.parseFromString(xslText, "application/xml");

        const processor = new XSLTProcessor();
        processor.importStylesheet(xsl);
        processor.setParameter(null, "pageId", pageId);

        const resultDocument = processor.transformToFragment(xml, document);

        const content = document.getElementById("content");
        content.innerHTML = "";
        content.appendChild(resultDocument);

        revealOnScroll();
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

function setupMouseBackground() {
    document.addEventListener("mousemove", function (e) {
        const x = e.clientX / window.innerWidth;
        const y = e.clientY / window.innerHeight;

        document.documentElement.style.setProperty("--mouse-x", `${x * 100}%`);
        document.documentElement.style.setProperty("--mouse-y", `${y * 100}%`);
    });
}

function revealOnScroll() {
    const revealElements = document.querySelectorAll(".museum-card, .compare-card, .info-card, .page-header");

    const observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add("show");
            }
        });
    }, {
        threshold: 0.15
    });

    revealElements.forEach(function (element) {
        element.classList.add("reveal");
        observer.observe(element);
    });
}