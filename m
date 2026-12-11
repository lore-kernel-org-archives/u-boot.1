Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A9E606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DM7e+cX0;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d8fA+Hsp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1684D40B2F;
	Fri, 11 Dec 2026 07:54:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cdfMo3moxooq; Fri, 11 Dec 2026 07:54:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C12F840B11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796975666;
	b=NfNBNcNGTNClc3Aw0A9i0N4KnIAGw3wjH6BxvKtuH8ZQ+6TVSLJBHca9aROJllNPxcIi
	 0Cu0JFlGIegxg7gVr1M6TQuPHpce/lykBn8AVQ4Xtf99t9zW0P33GKdVDBkx0ioFaid1n
	 h9WJtsK2OWkfI9gXOrfA7AiaGkGf7Z5kmuEzCagPx91KX6dLjVf+5Niq8lZ5ryw/NUiv3
	 uvBQZQGCJ2PLGnn7INnuuusnWJ/gGl/CjOHAdUTFVY2lk7ckoQ5bBLx9OCTWF/QBUuysf
	 x/r9JlJwboSc0HjBLklIW57Us/zH1GEXC1vwI4tzL78ypo68ncALsfYDED2SeY+WDNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796975666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=O8EhMYraG2cxaPoGcyjWxZVrK7AUiQY+Q4ZGptD+OzA=;
	b=HNmYdWfvnfw7udL+l5+yVzVQ6FfZojdHevjsWx1Kk5gPwD0uBXDcJR9lfe7x9ZHuJ45u
	 R03Ru35RLQidLs2qOrjnixdg1riL0BtqObWlIRoZ8s9weqkRZPMP5Y5JMJhSYSC7AOLas
	 FwTgrWWTcq6pRzQrPBeo5h/RFdfglM9a1tcYZSTCJ+ZCcFEQRll006kTBH/UQKSPKtfFr
	 HSXSZv4714uICJMbTV3xLbZEtWn43XM+w/0LJkLdb0/yVHRxDD6KXKC/Aj2RQAUIKj3nC
	 isaloZyksNytvhwRx7Mc4wD4/43vaoH6Aipi2ERE1Ips5YZbJiMhb1AqSNCI+dkegGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796975666;
	bh=O8EhMYraG2cxaPoGcyjWxZVrK7AUiQY+Q4ZGptD+OzA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DM7e+cX0Nm9YLiorzK1xGrEg9q+ELzIoiTTpXw1APN149Blu78NVt5N/e+Aa1xkMP
	 mxv5Ti+dPyRV/Jil7Zyf5Tf6sNrCr7+o0jwvwYGxFMw40DhLzmkNLylYXGVDgLO1UO
	 amnZcOMDqM1h2Ynlzrrz0td5CWLD1eveY92pDKKI+2askf+hbaQT2KEgXrioz7sZvB
	 9tlMQuB0d7V3IO+xW9LGJqK66z/SSQD2BCAaxVP/6FYiki3O9IMUTXwzKo/u1tt47H
	 Jj9xGzIB6wR6LeGgYqr7bUTSipxXZnHW2EKuUUwdl5PPaX7zLvwi1M7QWEKKayzIal
	 oTYzLicvX8aAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C12F840B11;
	Fri, 11 Dec 2026 07:54:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D929E778
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB0F580DE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8jiBwwgxjoRO for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 07:54:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0CE2810F7
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=sgdfkk@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=d8fA+Hsp
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0CE2810F7
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:54:15 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id E6CFA83108; Fri, 11 Dec 2026 08:54:12 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id E3637839DF
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 08:54:04 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=163.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=sgdfkk@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=O8
 EhMYraG2cxaPoGcyjWxZVrK7AUiQY+Q4ZGptD+OzA=; b=d8fA+HsphTeUyiHj5L
 XFYHSZx/60aOFEXo4YmAWiv0bLCyM61zYdwrVz113IwrVnscmfZk29PFb1G89s+6
 CcN+wX7NdJbP35S4JCRJiG36Au0EJIGjXsEP5Ih9M6PLfp6e38c7N9KK+0jNeMFs
 znswW6NThr99RwhVZOFrrbZXw=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3X80KrBtr8BPPNw--.23224S2; 
 Fri, 11 Dec 2026 15:53:46 +0800 (CST)
From: Du Huanpeng <sgdfkk@163.com>
To: u-boot@lists.denx.de
Cc: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Du Huanpeng <u74147@gmail.com>
Subject: [PATCH 1/2] phy: davicom: add DM9161B/C PHY ID
Date: Fri, 11 Dec 2026 15:53:45 +0800
Message-ID: <20261211075346.1954770-1-sgdfkk@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X80KrBtr8BPPNw--.23224S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur4UCw4DJr4rtr4fAF4kXrb_yoW8JFW5pa
 1Sqr13ArWjq3WIyw4Iyw10gFy3ZFyfArW3KFZFgwnYqw1DJa4UXr98K3W2yw15Jrs8WFW3
 ta1Dt3s3WasrX37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U0Ap5UUUUU=
X-CM-SenderInfo: xvjgwyrn6rljoofrz/xtbC5wzPJ2sbrAwk4QAA3W
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_FAIL,SPF_HELO_NONE,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Du Huanpeng <u74147@gmail.com>

Add PHY ID for Davicom DM9161B/C (0x0181b8b0, mask 0xffffff0), which
was added in Linux commit 1059261e7d6a ("net: phy: davicom: add IDs for
DM9161B and C variants"), in preparation for Loongson LS1C300B
Smartloong-1C board support.

As that Linux commit notes, DM9161B/C use the same model ID as DM9161A
(only the revision LSB differs, which is masked out) and are for
practical purposes the same.

Tested on Smartloong-1C (LS1C300B, DM9161C, RMII mode, 10 Mbps).
Link: https://git.kernel.org/torvalds/c/1059261e7d6a

Signed-off-by: Du Huanpeng <u74147@gmail.com>
---
 drivers/net/phy/davicom.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/phy/davicom.c b/drivers/net/phy/davicom.c
index 52c7189b904..88a61c3cc43 100644
--- a/drivers/net/phy/davicom.c
+++ b/drivers/net/phy/davicom.c
@@ -76,3 +76,14 @@ U_BOOT_PHY_DRIVER(dm9161) = {
 	.startup = &dm9161_startup,
 	.shutdown = &genphy_shutdown,
 };
+
+/* Davicom DM9161B/C */
+U_BOOT_PHY_DRIVER(dm9161bc) = {
+	.name = "Davicom DM9161B/C",
+	.uid = 0x0181b8b0,
+	.mask = 0xffffff0,
+	.features = PHY_BASIC_FEATURES,
+	.config = &dm9161_config,
+	.startup = &dm9161_startup,
+	.shutdown = &genphy_shutdown,
+};
-- 
2.43.0

