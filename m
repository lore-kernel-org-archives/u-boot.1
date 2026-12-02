Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967BC606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QPc2zdDD;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=erRP12F9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 658B080A80;
	Wed,  2 Dec 2026 15:48:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xnbkKUohVjc7; Wed,  2 Dec 2026 15:48:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E7A2808C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796226513;
	b=jwSGeI+G30IqVfGkK29xg7lTsaErv7StXLhfDzMwVgVeFaZ1/EZdys0WJLY6eT9o4Zd5
	 /qKiCRDGe5RTJTHmIhJFvJvLQPT6Ec4DQCS2fmInfFzO8zoWz0sbAW40B/Tlg8Ohvm/m0
	 bV1jrsHfwVXQ1Ui7sRhWKSNNAKr4akbLj/yVseWnLAhMvtgzuNS3cppHsVicGZB/XpRL/
	 zDKlL0K5x3e4v+xlODM86fko3LB985jzzTweg83IazxuSIlGXEZlFXPqdPhpl4wCTsOr8
	 eDYPAQTMT+ClqW3fqBStlwsgdxjCHtBcrOOKVV/K3K2NV/hHF+vo5+AeVW0Wq6Zrz4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796226513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ds7ujtMGyZ00LZ0iqZFgubN7+SwHXOsHituSR2NoxGo=;
	b=i8cBxLy5Y2BtELQCN3GzUirROgp6vrwc3lbdtf7TtllbfZD5xb7/L7doUHN42s966eMB
	 v/jjS9Vi+qtoCA1KjB5Fo4Gghw8tV80zM/mpRGIMzvm8rajk8LSbX1wU0UlZGCu1h2+dH
	 XvcanaZQKsk/HfNcTlcOaDnxTbjPvStraMllP4aOjvoM4+Ba8TmB/7rsprLHNNTU67KVG
	 5FaI07puz12dOg5XOwFRvRlis8hRx4Vj7TYXaGnF67gwODhrSoJeew37oDGOSNhjUVX2M
	 MU+9dQCY5R57N2qJAtEkwSNPo1+qbRs0pf4ySuFdhHQfx3jfNR+PcmJlzy7YAbhNfvw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796226513;
	bh=ds7ujtMGyZ00LZ0iqZFgubN7+SwHXOsHituSR2NoxGo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QPc2zdDD53IMwzv44fBW/dOcRB3bHYiGU7RdtaOplsOwXdLsHSiKeDWHz+dthu7t8
	 P7t+rIs2oqgUfMUDDBZseabQHw3iwoXhLjth1WM/A3LejAIdn27/gKWuQaSBW/BLR3
	 +P2v0FfoVDmvVlAwh8jRe0psghj840TGcIEWdoLDv/sEHQpDeH+6zhJ5/EiDfZcT62
	 m+znk51PgTaS5eZhR2TXtaiG6fVjYpltdBL61yo62X28oWPIKM4iE19DJnPNB3/tGd
	 /5Ug96MjUNijqqV3GhVGJDnv5W4H1qHq32+99pzBMDQxNxMwr3gnQp0iMuWvDL+nsv
	 k7mlwLeCTGS0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E7A2808C8;
	Wed,  2 Dec 2026 15:48:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE8BF158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:48:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B472C607D4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jLjaqQPxIMrZ for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:48:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31E9E606B6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=erRP12F9
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31E9E606B6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:48:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 517EFC01332;
 Wed,  2 Dec 2026 15:48:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 442F46075F;
 Wed,  2 Dec 2026 15:48:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4A98E11EA1C60; Wed, 02 Dec 2026 16:48:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796226505; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=ds7ujtMGyZ00LZ0iqZFgubN7+SwHXOsHituSR2NoxGo=;
 b=erRP12F9IJTdOCe437dBB3xYX3FWr9FScIabEJpy7g/wafc4EMml5CZf76125/WA7uAvZa
 W+QGdFNn16uMiBJGnK662oaj9EM4birx6ddvjYQeGc1XS6MLjcpF8/aJkPnUdzye7I6lat
 0vI3vIff1QeWwTfPVJu4RgOneRiL9nG1K7wCCBmxAwjwWwkdgNTSrT8vDi7PJOhl/nMlQQ
 brdSvfb0fM+pY4EcrhCY4z+KGKl64s5GR7j0edG2C1dVlszBYP2QfWMwbZjFifPJ8p6LVK
 GzwOoVueX86qmLuFFuwmogjCJDXk7OmJoQvVuCkXXZE/6/0oaTnDUNBjX6H/3A==
From: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
To: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 u-boot@lists.u-boot-project.org,
 "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Subject: [PATCH] mmc: snps_sdhci: support Synopsys DWCMSHC
Date: Wed,  2 Dec 2026 16:48:13 +0100
Message-ID: <20261202154814.285436-1-richard.genoud@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for Synopsys DesignWare Cores Mobile Storage Host
Controller.

Tested with Synaptic sl2619-rdk board on eMMC hs400.

Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
---
 drivers/mmc/snps_sdhci.c | 1 +
 1 file changed, 1 insertion(+)

NB: it needs the patch "mmc: snps_sdhci: Add missing sentinel" to apply
cleanly:
https://lore.kernel.org/u-boot/20261117142747.219005-1-richard.genoud@bootlin.com/

diff --git a/drivers/mmc/snps_sdhci.c b/drivers/mmc/snps_sdhci.c
index 4c1a7f1892aa..a665774b02b1 100644
--- a/drivers/mmc/snps_sdhci.c
+++ b/drivers/mmc/snps_sdhci.c
@@ -430,6 +430,7 @@ static int snps_sdhci_bind(struct udevice *dev)
 
 static const struct udevice_id snps_sdhci_ids[] = {
 	{ .compatible = "thead,th1520-dwcmshc" },
+	{ .compatible = "snps,dwcmshc-sdhci" },
 	{ /* sentinel */ }
 };
 
-- 
2.56.1

