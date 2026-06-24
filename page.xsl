<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    <xsl:param name="pageId"/>

    <xsl:template match="/researchWebsite">
        <xsl:choose>
            <xsl:when test="$pageId = 'home'">
                <xsl:call-template name="homePage"/>
            </xsl:when>
            <xsl:when test="$pageId = 'structure'">
                <xsl:for-each select="sections/section[@id = 'structure']">
                    <xsl:call-template name="aspectPage"/>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$pageId = 'validation'">
                <xsl:for-each select="sections/section[@id = 'validation']">
                    <xsl:call-template name="aspectPage"/>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$pageId = 'performance'">
                <xsl:for-each select="sections/section[@id = 'performance']">
                    <xsl:call-template name="aspectPage"/>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$pageId = 'applications'">
                <xsl:for-each select="sections/section[@id = 'applications']">
                    <xsl:call-template name="aspectPage"/>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$pageId = 'references'">
                <xsl:call-template name="referencesPage"/>
            </xsl:when>
            <xsl:otherwise>
                <section class="page-header">
                    <p class="eyebrow">XML vs JSON Museum</p>
                    <h1>Page Not Found</h1>
                    <p>The requested XML section could not be found.</p>
                </section>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- ========================= -->
    <!-- Home Page -->
    <!-- ========================= -->
    <xsl:template name="homePage">
        <section class="hero-section enhanced-hero">
            <div class="hero-content">
                <p class="eyebrow">DMT313 XML Design Technology</p>
                <h1><xsl:value-of select="home/mainTitle"/></h1>
                <p class="hero-subtitle"><xsl:value-of select="home/subtitle"/></p>
                <p class="hero-description"><xsl:value-of select="home/intro"/></p>
                <div class="hero-actions">
                    <xsl:for-each select="home/homeActions/action">
                        <a class="hero-button">
                            <xsl:attribute name="href"><xsl:value-of select="@href"/></xsl:attribute>
                            <xsl:value-of select="@label"/>
                        </a>
                    </xsl:for-each>
                </div>
            </div>
            <div class="hero-panel">
                <div class="floating-code-card xml-mini">
                    <span>XML SOURCE</span>
                    <code>&lt;section id="structure"&gt;...&lt;/section&gt;</code>
                </div>
                <div class="floating-code-card xsl-mini">
                    <span>XSLT TRANSFORM</span>
                    <code>xsl:for-each select="sections/section"</code>
                </div>
                <div class="floating-code-card html-mini">
                    <span>HTML OUTPUT</span>
                    <code>Separate pages + navigation menu</code>
                </div>
            </div>
        </section>

        <section class="content-section intro-detail-section">
            <h2>Project Overview</h2>
            <div class="intro-detail-grid">
                <xsl:for-each select="home/introDetails/paragraph">
                    <article class="info-card">
                        <p><xsl:value-of select="."/></p>
                    </article>
                </xsl:for-each>
            </div>
        </section>

        <section class="content-section">
            <h2>How This Website Uses XML Technologies</h2>
            <p class="section-lead">The website is not only a research page. It is also a practical demonstration of XML, XSD, XPath, XSLT, HTML, CSS, and JavaScript working together.</p>
            <div class="flowline-grid">
                <xsl:for-each select="home/technologyFlow/step">
                    <article class="flow-step flowline-step">
                        <span><xsl:value-of select="@number"/></span>
                        <h3><xsl:value-of select="title"/></h3>
                        <p><xsl:value-of select="description"/></p>
                    </article>
                </xsl:for-each>
            </div>
        </section>

        <section class="overview-section">
            <h2>Research Exhibition Areas</h2>
            <div class="card-grid rich-card-grid">
                <xsl:for-each select="home/scopeCards/card">
                    <a class="museum-card rich-museum-card">
                        <xsl:attribute name="href"><xsl:value-of select="@href"/></xsl:attribute>
                        <span class="card-number"><xsl:value-of select="@number"/></span>
                        <h3><xsl:value-of select="@title"/></h3>
                        <p><xsl:value-of select="."/></p>
                    </a>
                </xsl:for-each>
            </div>
        </section>

        <section class="content-section">
            <h2>Coursework Requirement Checklist</h2>
            <div class="requirement-grid">
                <xsl:for-each select="home/requirementCards/card">
                    <article class="requirement-card">
                        <div class="check-icon">✓</div>
                        <h3><xsl:value-of select="@title"/></h3>
                        <p><xsl:value-of select="."/></p>
                    </article>
                </xsl:for-each>
            </div>
        </section>

        <section class="content-section">
            <h2>Quick Comparison Snapshot</h2>
            <div class="table-card glow-table">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Factor</th>
                            <th>XML</th>
                            <th>JSON</th>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="home/quickComparison/factor">
                            <tr>
                                <td><strong><xsl:value-of select="@name"/></strong></td>
                                <td><xsl:value-of select="xml"/></td>
                                <td><xsl:value-of select="json"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="content-section">
            <div class="insight-card final-home-note">
                <h2>Central Research Conclusion</h2>
                <p><xsl:value-of select="home/finalNote"/></p>
            </div>
        </section>
    </xsl:template>

    <!-- ========================= -->
    <!-- Reusable Aspect Page -->
    <!-- ========================= -->
    <xsl:template name="aspectPage">
        <section class="page-header visual-split visual-page-header">
            <div class="header-copy">
                <p class="eyebrow">Aspect <xsl:value-of select="@number"/> · <xsl:value-of select="contentHint"/></p>
                <h1><xsl:value-of select="title"/></h1>
                <p><xsl:value-of select="description"/></p>
                <xsl:if test="keyMessage">
                    <div class="key-message">
                        <span>Key idea</span>
                        <strong><xsl:value-of select="keyMessage"/></strong>
                    </div>
                </xsl:if>
            </div>
            <xsl:if test="visualImage">
                <div class="image-frame hero-visual">
                    <img>
                        <xsl:attribute name="src"><xsl:value-of select="visualImage/@src"/></xsl:attribute>
                        <xsl:attribute name="alt"><xsl:value-of select="visualImage/@alt"/></xsl:attribute>
                    </img>
                    <p class="image-caption"><xsl:value-of select="visualImage/@caption"/></p>
                </div>
            </xsl:if>
        </section>

        <section class="compare-section compact-top">
            <div class="compare-card xml-card">
                <h2>XML Side</h2>
                <p><xsl:value-of select="xmlPoint"/></p>
            </div>
            <div class="vs-badge">VS</div>
            <div class="compare-card json-card">
                <h2>JSON Side</h2>
                <p><xsl:value-of select="jsonPoint"/></p>
            </div>
        </section>

        <xsl:if test="highlights/highlight">
            <section class="content-section compact-top">
                <h2>Key Research Points</h2>
                <div class="highlight-grid auto-grid">
                    <xsl:for-each select="highlights/highlight">
                        <article>
                            <xsl:attribute name="class">
                                <xsl:text>highlight-card </xsl:text><xsl:value-of select="@format"/>
                            </xsl:attribute>
                            <span class="format-badge"><xsl:value-of select="@format"/></span>
                            <h3><xsl:value-of select="title"/></h3>
                            <p><xsl:value-of select="description"/></p>
                        </article>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="codeExamples/codeExample">
            <section class="content-section">
                <h2>Code Examples</h2>
                <p class="section-lead">The code samples show how the research concepts appear in actual XML, XSD, JSON, or JSON Schema syntax.</p>
                <div class="code-showcase">
                    <xsl:for-each select="codeExamples/codeExample">
                        <article>
                            <xsl:attribute name="class">
                                <xsl:text>code-card </xsl:text><xsl:value-of select="@format"/>
                            </xsl:attribute>
                            <div class="code-head">
                                <span class="format-badge"><xsl:value-of select="@format"/></span>
                                <h3><xsl:value-of select="@title"/></h3>
                            </div>
                            <pre><code><xsl:value-of select="."/></code></pre>
                        </article>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="integrityFlow/step">
            <section class="content-section compact-top">
                <h2>Data Integrity Flow</h2>
                <p class="section-lead">Validation works like a safety checkpoint between the sender and the receiving system.</p>
                <div class="flow-grid auto-grid">
                    <xsl:for-each select="integrityFlow/step">
                        <article class="flow-step">
                            <span><xsl:value-of select="@number"/></span>
                            <h3><xsl:value-of select="title"/></h3>
                            <p><xsl:value-of select="description"/></p>
                        </article>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="riskExample">
            <section class="content-section">
                <div class="risk-lab">
                    <div class="risk-main">
                        <p class="eyebrow">Real System Risk</p>
                        <h2><xsl:value-of select="riskExample/title"/></h2>
                        <p><xsl:value-of select="riskExample/scenario"/></p>
                        <div class="missing-list">
                            <xsl:for-each select="riskExample/missingFields/field">
                                <span>Missing: <xsl:value-of select="."/></span>
                            </xsl:for-each>
                        </div>
                    </div>
                    <div class="risk-result">
                        <h3>Why validation matters</h3>
                        <p><xsl:value-of select="riskExample/result"/></p>
                    </div>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="metrics/metric">
            <section class="metric-section">
                <h2>Performance Dashboard</h2>
                <div class="metric-grid">
                    <xsl:for-each select="metrics/metric">
                        <div class="metric-card">
                            <p class="metric-format"><xsl:value-of select="@format"/></p>
                            <h2><xsl:value-of select="value"/></h2>
                            <p><xsl:value-of select="note"/></p>
                        </div>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="analysisBlocks/block">
            <section class="content-section">
                <h2>Detailed Analysis</h2>
                <div class="analysis-grid auto-grid">
                    <xsl:for-each select="analysisBlocks/block">
                        <article>
                            <xsl:attribute name="class">
                                <xsl:text>analysis-card </xsl:text><xsl:value-of select="@format"/>
                            </xsl:attribute>
                            <span class="format-badge"><xsl:value-of select="@format"/></span>
                            <h3><xsl:value-of select="@title"/></h3>
                            <p><xsl:value-of select="."/></p>
                        </article>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="performanceTable/factor">
            <section class="content-section">
                <h2>Performance Comparison Table</h2>
                <div class="table-card">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Performance Factor</th>
                                <th>XML</th>
                                <th>JSON</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="performanceTable/factor">
                                <tr>
                                    <td><strong><xsl:value-of select="@name"/></strong></td>
                                    <td><xsl:value-of select="xml"/></td>
                                    <td><xsl:value-of select="json"/></td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </div>
            </section>

            <section class="content-section">
                <h2>Visual Performance Summary</h2>
                <div class="progress-card">
                    <div class="progress-row">
                        <span>File Size Efficiency</span>
                        <div class="progress-pair">
                            <p>XML</p><div class="progress-bar"><div class="progress-fill w55"></div></div>
                            <p>JSON</p><div class="progress-bar"><div class="progress-fill w90"></div></div>
                        </div>
                    </div>
                    <div class="progress-row">
                        <span>Lightweight Transfer</span>
                        <div class="progress-pair">
                            <p>XML</p><div class="progress-bar"><div class="progress-fill w50"></div></div>
                            <p>JSON</p><div class="progress-bar"><div class="progress-fill w95"></div></div>
                        </div>
                    </div>
                    <div class="progress-row">
                        <span>Structure and Transformation</span>
                        <div class="progress-pair">
                            <p>XML</p><div class="progress-bar"><div class="progress-fill w95"></div></div>
                            <p>JSON</p><div class="progress-bar"><div class="progress-fill w60"></div></div>
                        </div>
                    </div>
                </div>
                <p class="chart-note">This visual summary is a conceptual representation of the research discussion.</p>
            </section>
        </xsl:if>

        <xsl:if test="useCaseGroups/group">
            <section class="usecase-section">
                <xsl:for-each select="useCaseGroups/group">
                    <div>
                        <xsl:attribute name="class"><xsl:text>usecase-group </xsl:text><xsl:value-of select="@format"/></xsl:attribute>
                        <div class="group-header">
                            <span class="format-badge"><xsl:value-of select="@format"/></span>
                            <h2><xsl:value-of select="@title"/></h2>
                        </div>
                        <div class="usecase-grid">
                            <xsl:for-each select="useCase">
                                <div class="usecase-card">
                                    <h3><xsl:value-of select="name"/></h3>
                                    <p><xsl:value-of select="reason"/></p>
                                </div>
                            </xsl:for-each>
                        </div>
                    </div>
                </xsl:for-each>
            </section>
        </xsl:if>

        <xsl:if test="formatChoiceTable/choice">
            <section class="content-section">
                <h2>Format Choice Table</h2>
                <div class="table-card">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>System Need</th>
                                <th>More Suitable Format</th>
                                <th>Reason</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="formatChoiceTable/choice">
                                <tr>
                                    <td><strong><xsl:value-of select="@need"/></strong></td>
                                    <td><span class="format-badge"><xsl:value-of select="@format"/></span></td>
                                    <td><xsl:value-of select="reason"/></td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="decisionGuide/decision">
            <section class="content-section">
                <h2>Decision Guide</h2>
                <div class="decision-grid auto-grid">
                    <xsl:for-each select="decisionGuide/decision">
                        <div class="decision-card">
                            <p><xsl:value-of select="@question"/></p>
                            <strong>Use <xsl:value-of select="@format"/></strong>
                        </div>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="comparisonTable/factor">
            <section class="content-section">
                <h2>Comparison Table</h2>
                <div class="table-card">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Factor</th>
                                <th>XML</th>
                                <th>JSON</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="comparisonTable/factor">
                                <tr>
                                    <td><strong><xsl:value-of select="@name"/></strong></td>
                                    <td><xsl:value-of select="xml"/></td>
                                    <td><xsl:value-of select="json"/></td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="chooseGuide/option">
            <section class="content-section">
                <h2>Format Selection Guide</h2>
                <div class="choice-grid">
                    <xsl:for-each select="chooseGuide/option">
                        <article>
                            <xsl:attribute name="class">
                                <xsl:text>choice-card </xsl:text><xsl:value-of select="@format"/>
                            </xsl:attribute>
                            <span class="format-badge"><xsl:value-of select="@format"/></span>
                            <h3><xsl:value-of select="title"/></h3>
                            <p><xsl:value-of select="description"/></p>
                        </article>
                    </xsl:for-each>
                </div>
            </section>
        </xsl:if>

        <xsl:if test="finalInsight">
            <section class="content-section">
                <div class="insight-card">
                    <h2>Final Insight</h2>
                    <p><xsl:value-of select="finalInsight"/></p>
                </div>
            </section>
        </xsl:if>
    </xsl:template>

    <!-- ========================= -->
    <!-- References Page -->
    <!-- ========================= -->
    <xsl:template name="referencesPage">
        <section class="page-header references-header">
            <p class="eyebrow">References</p>
            <h1><xsl:value-of select="references/title"/></h1>
            <p><xsl:value-of select="references/description"/></p>
        </section>

        <section class="content-section compact-top">
            <h2>APA Reference List</h2>
            <div class="reference-list">
                <xsl:for-each select="references/reference">
                    <article class="reference-card">
                        <span class="format-badge"><xsl:value-of select="@type"/></span>
                        <p class="reference-text">
                            <xsl:value-of select="author"/> (<xsl:value-of select="year"/>). <em><xsl:value-of select="title"/></em>. <xsl:value-of select="source"/>.
                        </p>
                        <xsl:if test="string-length(url) &gt; 0">
                            <a class="reference-link">
                                <xsl:attribute name="href"><xsl:value-of select="url"/></xsl:attribute>
                                <xsl:attribute name="target">_blank</xsl:attribute>
                                <xsl:value-of select="url"/>
                            </a>
                        </xsl:if>
                    </article>
                </xsl:for-each>
            </div>
        </section>

        <section class="content-section">
            <div class="insight-card">
                <h2>How References Support the Website</h2>
                <p>The XML and JSON specifications support the definition of the two formats. XML Schema and JSON Schema sources support the validation discussion. The comparison and database studies support the performance and real-world application pages.</p>
            </div>
        </section>
    </xsl:template>

</xsl:stylesheet>
