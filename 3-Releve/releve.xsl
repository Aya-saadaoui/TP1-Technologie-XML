<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    <xsl:template match="/">
        <html>
            <head><title>Relevé de compte</title></head>
            <body>
                <h2>Relevé de compte</h2>
                <p>RIB : <xsl:value-of select="releve/@RIB"/></p>
                <p>Date du relevé : <xsl:value-of select="releve/dateReleve"/></p>
                <p>Solde : <xsl:value-of select="releve/solde"/></p>
                <p>Période : du <xsl:value-of select="releve/operations/@dateDebut"/>
                    au <xsl:value-of select="releve/operations/@dateFin"/></p>
                <table border="1" width="90%">
                    <tr><th>Type</th><th>Date</th><th>Montant</th><th>Description</th></tr>
                    <xsl:for-each select="releve/operations/operation">
                        <tr>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@montant"/></td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                <p>Total débit : <xsl:value-of select="sum(//operation[@type='DEBIT']/@montant)"/></p>
                <p>Total crédit : <xsl:value-of select="sum(//operation[@type='CREDIT']/@montant)"/></p>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>