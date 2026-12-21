<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    <xsl:output method="html"/>
    
    <xsl:template match="/">
        <html>
            <head><title>Biblio</title></head>
            <body>
                <h1>Liste des emprunts</h1>
                <xsl:for-each select="biblio/etudiant">
                    <p>
                        Code : <xsl:value-of select="@code"/><br/>
                        Nom : <xsl:value-of select="@nom"/><br/>
                        Prénom : <xsl:value-of select="@prenom"/><br/>
                        Age : <xsl:value-of select="@age"/>
                    </p>
                    <table border="1" width="90%">
                        <tr>
                            <th>ID</th>
                            <th>Titre</th>
                            <th>Date d'emprunt</th>
                            <th>Rendu</th>
                        </tr>
                        <xsl:for-each select="livre">
                            <tr>
                                <td><xsl:value-of select="@id"/></td>
                                <td><xsl:value-of select="@titre"/></td>
                                <td><xsl:value-of select="@dateEmprunt"/></td>
                                <td><xsl:value-of select="@rendu"/></td>
                            </tr>
                        </xsl:for-each>
                        <tr>
                            <td colspan="3">Livres empruntés</td>
                            <td><xsl:value-of select="count(livre)"/></td>
                        </tr>
                        <tr>
                            <td colspan="3">Livres rendus</td>
                            <td><xsl:value-of select="count(livre[@rendu='oui'])"/></td>
                        </tr>
                        <tr>
                            <td colspan="3">Livres non rendus</td>
                            <td><xsl:value-of select="count(livre[@rendu='non'])"/></td>
                        </tr>
                    </table>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>