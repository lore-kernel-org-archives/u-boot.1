Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDCD606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WGvivXS6;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZTZN65KQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA6B16070A;
	Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B1RUFLVci9sE; Tue, 22 Dec 2026 19:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF04B60816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969171;
	b=WC4oIM+7LVA9lcQ/hqueFaNIqVSwIE+vC53hkpJx5PZiEXgpM6S0d8cNjJwMZtgpT0Au
	 gvVrQVtUnG1GKD6vSLz4P+49xXmJSjhA4ioVdWcYwodPaCtKGtbGAyK7FuCinElTS7CRO
	 1jmzoD0ody+K723s9srpCX98I3jwtuDi/I0cOlsnyFVSxD9YCT4gRzBW46BsZQo60sisb
	 ke64C/E0jxCmWhh4BWUWWwfRdH+XYVdmjtdhQrA9yaMksMas1W+JiF7qN8PVrBFu3doEK
	 IkX93XPmGIy+AbVoFc6FWmHAXkOFc86rmMsWtD410IE/NF/N3OBP4ZUI3eKkYwytppw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mFAuvhBFpKOaLw+LhauMoR8V17HafbfGnvD4eX1a8LY=;
	b=K+A7b0LvwIgyhhsZm4LZx1dXi+IaPGR84gDSfHqm7gRpnqFz4rcGDNbyFDdKr3lbVzx4
	 bpIUmHFDojYWlY5riQGaOEJp3MFYo63yVGzOWBEYWZHDu5epfg7EZooDC2EsOXn8q2Hi4
	 tlOlmt5mZrGUjcjB5LCffrjlad9xVWK0BamZ31NBLc+c04Km3eeSx+KJxCUGtfW4bpqV/
	 5xXgXLBC1KzhNSpzDOh4dpXSs3LoX/UDzPXON9hezcgSbDBuYOawoqW+Rqi59n7KlE8lV
	 6gHjLnJtwLSunnOijetUN0J05QAlQs26vJ0SEgH/tnxPS2AaOO0K6PHsX6/Z962oqEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969171;
	bh=mFAuvhBFpKOaLw+LhauMoR8V17HafbfGnvD4eX1a8LY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WGvivXS6ACakR4ZXfmwomLtqOAo+FINDzp4WO451jpI3ISrBm1xXgQeQ5NTDtH4Y/
	 DLwgsfeF/SyUUnOX5LushB9a6n/8sXYgEHfgNm54le2YTVcbEAlPAkcleDJ18QO52q
	 vV0Qfskh7JtnjE8cvrD7U3BuBWHOxOq52SARmdy0WWWgzk899jboAMQtvg19cAcgty
	 fqQ9AdxFnGr4BQF20DK/OFtYBWzC9pwp3yRoVwjUpxNfXP4kPb+nfprwGwbk4DoFV7
	 wp22mwR3730JFRZZ9LVAjChf028OU7oXUFaWF+8TnVgo81KEXgEGtAMmSO+wFk0adz
	 50kais4ZPxEkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF04B60816;
	Tue, 22 Dec 2026 19:52:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7DB11A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A72D7400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D7dKpKrKpKh3 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2BBD440098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=ZTZN65KQ
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2BBD440098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:52:47 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jv5Q45TSzzKs69;
 Tue, 22 Dec 2026 20:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969164;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=mFAuvhBFpKOaLw+LhauMoR8V17HafbfGnvD4eX1a8LY=;
 b=ZTZN65KQZ0Xl7PGh0zV7XFS/q4zSnKdb8o+Xiw5xLiwhHgocGngHkazrDHVfzOpNts9B3G
 hT9EDPVPBjhIWqBbbs4E9dQ8QV13vO6zjAWufXqE77mOePJcKfSRRIYW0gS+PgBOGqBA/A
 /vm4eeKPhkSWhsnFC3pqwQRyrYXIfZAY0neMGgihjwFXOiERHivPVtqcv+PGBL0v8vYwS2
 m/dmBdlAjDdEpmvGseYAkP8oGwDsvZ3Yg/zuc58na6ti/AOcQdz5VlNiJZgkry08p+b+NJ
 weZLN4Vr7LR4B9XORN270iE+tsrr9Tdf9KLaLrowTSdj5prOAnefbq28G1eJBg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Clement Le Goffic <clegoffic@baylibre.com>, Tom Rini <trini@konsulko.com>
Subject: [RFC][PATCH 01/12] env: flash: Split env_flash_load() between
 redundant and plain parts
Date: Tue, 22 Dec 2026 20:52:12 +0100
Message-ID: <20261222195238.99502-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 3ejkr3dmp55k4rxa1gtaw73d6fdahsof
X-MBO-RS-ID: 7d506c3755d9df35969
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of large ifdef in env_flash_load(), create two instances of
env_flash_load() and place them into the larger global ifdef which
selects between redundant and plain environment parts of the file.
This is a code consistency change, not a functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Clement Le Goffic <clegoffic@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 env/flash.c | 91 ++++++++++++++++++++++++++++-------------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 31dd1656e72..bc5e0e6d2b0 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -224,6 +224,52 @@ done:
 }
 #endif /* CMD_SAVEENV */
 
+#ifdef LOADENV
+static int env_flash_load(void)
+{
+	if (gd->env_addr != (ulong)&(flash_addr->data)) {
+		env_t *etmp = flash_addr;
+		ulong ltmp = end_addr;
+
+		flash_addr = flash_addr_new;
+		flash_addr_new = etmp;
+
+		end_addr = end_addr_new;
+		end_addr_new = ltmp;
+	}
+
+	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
+	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
+		char flag = ENV_REDUND_OBSOLETE;
+
+		gd->env_valid = ENV_REDUND;
+		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
+		flash_write(&flag,
+			    (ulong)&(flash_addr_new->flags),
+			    sizeof(flash_addr_new->flags));
+		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+	}
+
+	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
+	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
+		char flag = ENV_REDUND_ACTIVE;
+
+		gd->env_valid = ENV_REDUND;
+		flash_sect_protect(0, (ulong)flash_addr, end_addr);
+		flash_write(&flag,
+			    (ulong)&(flash_addr->flags),
+			    sizeof(flash_addr->flags));
+		flash_sect_protect(1, (ulong)flash_addr, end_addr);
+	}
+
+	if (gd->env_valid == ENV_REDUND)
+		puts("*** Warning - some problems detected "
+		     "reading environment; recovered successfully\n\n");
+
+	return env_import((char *)flash_addr, 1, H_EXTERNAL);
+}
+#endif /* LOADENV */
+
 #else /* ! CONFIG_ENV_ADDR_REDUND */
 
 #ifdef INITENV
@@ -308,56 +354,15 @@ done:
 }
 #endif /* CMD_SAVEENV */
 
-#endif /* CONFIG_ENV_ADDR_REDUND */
-
 #ifdef LOADENV
 static int env_flash_load(void)
 {
-#ifdef CONFIG_ENV_ADDR_REDUND
-	if (gd->env_addr != (ulong)&(flash_addr->data)) {
-		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
-
-		flash_addr = flash_addr_new;
-		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
-	}
-
-	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
-	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-		char flag = ENV_REDUND_OBSOLETE;
-
-		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
-		flash_write(&flag,
-			    (ulong)&(flash_addr_new->flags),
-			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
-	}
-
-	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
-	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
-		char flag = ENV_REDUND_ACTIVE;
-
-		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr, end_addr);
-		flash_write(&flag,
-			    (ulong)&(flash_addr->flags),
-			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr, end_addr);
-	}
-
-	if (gd->env_valid == ENV_REDUND)
-		puts("*** Warning - some problems detected "
-		     "reading environment; recovered successfully\n\n");
-#endif /* CONFIG_ENV_ADDR_REDUND */
-
 	return env_import((char *)flash_addr, 1, H_EXTERNAL);
 }
 #endif /* LOADENV */
 
+#endif /* CONFIG_ENV_ADDR_REDUND */
+
 U_BOOT_ENV_LOCATION(flash) = {
 	.location	= ENVL_FLASH,
 	ENV_NAME("Flash")
-- 
2.53.0

