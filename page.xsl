<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:param name="pageId"/>

    <xsl:template match="/researchWebsite">

        <xsl:choose>

            <!-- ========================= -->
            <!-- Home Page -->
            <!-- ========================= -->
            <xsl:when test="$pageId = 'home'">
                <section class="hero-section">
                    <div class="hero-content">
                        <p class="eyebrow">DMT313 XML Design Technology</p>

                        <h1>
                            <xsl:value-of select="home/mainTitle"/>
                        </h1>

                        <p class="hero-subtitle">
                            <xsl:value-of select="home/subtitle"/>
                        </p>

                        <p class="hero-description">
                            <xsl:value-of select="home/intro"/>
                        </p>
                    </div>
                </section>

                <section class="overview-section">
                    <h2>Research Exhibition Areas</h2>

                    <div class="card-grid">
                        <xsl:for-each select="sections/section">
                            <a class="museum-card">
                                <xsl:attribute name="href">
                                    <xsl:value-of select="concat(@id, '.html')"/>
                                </xsl:attribute>

                                <span class="card-number">
                                    <xsl:value-of select="@number"/>
                                </span>

                                <h3>
                                    <xsl:value-of select="title"/>
                                </h3>

                                <p>
                                    <xsl:value-of select="description"/>
                                </p>
                            </a>
                        </xsl:for-each>
                    </div>
                </section>
            </xsl:when>

            <!-- ========================= -->
            <!-- Performance Page -->
            <!-- ========================= -->
            <xsl:when test="$pageId = 'performance'">
                <xsl:for-each select="sections/section[@id = 'performance']">

                    <section class="page-header">
                        <p class="eyebrow">
                            Aspect <xsl:value-of select="@number"/>
                        </p>

                        <h1>
                            <xsl:value-of select="title"/>
                        </h1>

                        <p>
                            <xsl:value-of select="description"/>
                        </p>
                    </section>

                    <!-- Key Metrics -->
                    <section class="metric-section">
                        <div class="metric-grid">
                            <xsl:for-each select="metrics/metric">
                                <div class="metric-card">
                                    <p class="metric-format">
                                        <xsl:value-of select="@format"/>
                                    </p>

                                    <h2>
                                        <xsl:value-of select="value"/>
                                    </h2>

                                    <p>
                                        <xsl:value-of select="note"/>
                                    </p>
                                </div>
                            </xsl:for-each>
                        </div>
                    </section>

                    <!-- XML vs JSON Comparison -->
                    <section class="compare-section">
                        <div class="compare-card xml-card">
                            <h2>XML Side</h2>

                            <p>
                                <xsl:value-of select="xmlPoint"/>
                            </p>
                        </div>

                        <div class="vs-badge">VS</div>

                        <div class="compare-card json-card">
                            <h2>JSON Side</h2>

                            <p>
                                <xsl:value-of select="jsonPoint"/>
                            </p>
                        </div>
                    </section>

                    <!-- Performance Table -->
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
                                            <td>
                                                <strong>
                                                    <xsl:value-of select="@name"/>
                                                </strong>
                                            </td>

                                            <td>
                                                <xsl:value-of select="xml"/>
                                            </td>

                                            <td>
                                                <xsl:value-of select="json"/>
                                            </td>
                                        </tr>
                                    </xsl:for-each>
                                </tbody>
                            </table>
                        </div>
                    </section>

                    <!-- Visual Comparison -->
                    <section class="content-section">
                        <h2>Visual Comparison</h2>

                        <div class="progress-card">

                            <div class="progress-row">
                                <span>File Size Efficiency</span>

                                <div class="progress-pair">
                                    <p>XML</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w55"></div>
                                    </div>

                                    <p>JSON</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w90"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="progress-row">
                                <span>Lightweight Transfer</span>

                                <div class="progress-pair">
                                    <p>XML</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w50"></div>
                                    </div>

                                    <p>JSON</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w95"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="progress-row">
                                <span>Structure and Transformation</span>

                                <div class="progress-pair">
                                    <p>XML</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w95"></div>
                                    </div>

                                    <p>JSON</p>
                                    <div class="progress-bar">
                                        <div class="progress-fill w60"></div>
                                    </div>
                                </div>
                            </div>

                        </div>

                        <p class="chart-note">
                            This visual comparison is a conceptual summary based on the research discussion.
                        </p>
                    </section>

                    <!-- Final Insight -->
                    <section class="content-section">
                        <div class="insight-card">
                            <h2>Final Insight</h2>

                            <p>
                                <xsl:value-of select="finalInsight"/>
                            </p>
                        </div>
                    </section>

                </xsl:for-each>
            </xsl:when>

            <!-- ========================= -->
            <!-- Applications Page -->
            <!-- ========================= -->
            <xsl:when test="$pageId = 'applications'">
                <xsl:for-each select="sections/section[@id = 'applications']">

                    <section class="page-header">
                        <p class="eyebrow">
                            Aspect <xsl:value-of select="@number"/>
                        </p>

                        <h1>
                            <xsl:value-of select="title"/>
                        </h1>

                        <p>
                            <xsl:value-of select="description"/>
                        </p>
                    </section>

                    <!-- Use Case Groups -->
                    <section class="usecase-section">
                        <xsl:for-each select="useCaseGroups/group">
                            <div>
                                <xsl:attribute name="class">
                                    <xsl:text>usecase-group </xsl:text>
                                    <xsl:value-of select="@format"/>
                                </xsl:attribute>

                                <div class="group-header">
                                    <span class="format-badge">
                                        <xsl:value-of select="@format"/>
                                    </span>

                                    <h2>
                                        <xsl:value-of select="@title"/>
                                    </h2>
                                </div>

                                <div class="usecase-grid">
                                    <xsl:for-each select="useCase">
                                        <div class="usecase-card">
                                            <h3>
                                                <xsl:value-of select="name"/>
                                            </h3>

                                            <p>
                                                <xsl:value-of select="reason"/>
                                            </p>
                                        </div>
                                    </xsl:for-each>
                                </div>
                            </div>
                        </xsl:for-each>
                    </section>

                    <!-- Format Choice Table -->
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
                                            <td>
                                                <strong>
                                                    <xsl:value-of select="@need"/>
                                                </strong>
                                            </td>

                                            <td>
                                                <span class="format-badge">
                                                    <xsl:value-of select="@format"/>
                                                </span>
                                            </td>

                                            <td>
                                                <xsl:value-of select="reason"/>
                                            </td>
                                        </tr>
                                    </xsl:for-each>
                                </tbody>
                            </table>
                        </div>
                    </section>

                    <!-- Decision Guide -->
                    <section class="content-section">
                        <h2>Decision Guide</h2>

                        <div class="decision-grid">
                            <xsl:for-each select="decisionGuide/decision">
                                <div class="decision-card">
                                    <p>
                                        <xsl:value-of select="@question"/>
                                    </p>

                                    <strong>
                                        Use <xsl:value-of select="@format"/>
                                    </strong>
                                </div>
                            </xsl:for-each>
                        </div>
                    </section>

                    <!-- Final Insight -->
                    <section class="content-section">
                        <div class="insight-card">
                            <h2>Final Insight</h2>

                            <p>
                                <xsl:value-of select="finalInsight"/>
                            </p>
                        </div>
                    </section>

                </xsl:for-each>
            </xsl:when>

            <!-- ========================= -->
            <!-- References Page -->
            <!-- ========================= -->
            <xsl:when test="$pageId = 'references'">
                <section class="page-header">
                    <p class="eyebrow">References</p>

                    <h1>
                        <xsl:value-of select="references/title"/>
                    </h1>

                    <p>
                        <xsl:value-of select="references/description"/>
                    </p>
                </section>

                <section class="content-section">
                    <div class="info-card">
                        <h2>Academic References</h2>

                        <p>
                            Add the APA references from the report here. You can store them inside the references section in data.xml.
                        </p>
                    </div>
                </section>
            </xsl:when>

            <!-- ========================= -->
            <!-- Structure / Validation / Other Section Pages -->
            <!-- ========================= -->
            <xsl:otherwise>
                <xsl:for-each select="sections/section[@id = $pageId]">

                    <section class="page-header">
                        <p class="eyebrow">
                            Aspect <xsl:value-of select="@number"/>
                        </p>

                        <h1>
                            <xsl:value-of select="title"/>
                        </h1>

                        <p>
                            <xsl:value-of select="description"/>
                        </p>
                    </section>

                    <section class="compare-section">

                        <div class="compare-card xml-card">
                            <h2>XML Side</h2>

                            <p>
                                <xsl:value-of select="xmlPoint"/>
                            </p>
                        </div>

                        <div class="vs-badge">VS</div>

                        <div class="compare-card json-card">
                            <h2>JSON Side</h2>

                            <p>
                                <xsl:value-of select="jsonPoint"/>
                            </p>
                        </div>

                    </section>

                    <section class="content-section">
                        <div class="info-card">
                            <h2>Content Area</h2>

                            <p>
                                <xsl:value-of select="contentHint"/>
                            </p>
                        </div>
                    </section>

                </xsl:for-each>
            </xsl:otherwise>

        </xsl:choose>

    </xsl:template>

</xsl:stylesheet>