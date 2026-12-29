Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A72606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uc/x0+U+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PWoSHfq0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4ADC606B3;
	Tue, 29 Dec 2026 21:26:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d1QOU8DvB0xh; Tue, 29 Dec 2026 21:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F00A660697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579593;
	b=IUUOy7AC1B2mQTpYZ8Gsp0NapxgKw42/tcih1JxOnDdSAcKN8MD3gm+bgk+YhssCLhQt
	 ewljMeGGIxteuUAN74423ZNhiYWXjdok2tOPXlwctJpxCQwjAeMeqgYdPT48H9cXCVS4q
	 aawwN2PnRD7SpA+yPKNoFFQ9SNGKQ5VNWej3k7CASnny4GDVw5zROJkC4p/3OZr+QaUQK
	 n+NwA8GmvqhA0bL5eZGw9DN1pQTDaR8AUOpyDzFyXEyytlSA8YWtaXLY8tOsSSwlkZzIT
	 12GcirK/Jy2B8cGdnJSmgOM0xv5h0ys2yy+luaqLN76ni6nwMEceqqbZLsPYo2ctwug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yGBqWfLRHxWf4DaLSrRdB/IO6bI0NYZAJ3ZRnzr7oWk=;
	b=MIGg8TSGOuc1jPlWrSfRCuWL4aWXw8u4WaMQuImr/TKoHziK48N16nJHjf2udNMdYfMq
	 86TpQdYMMtxdtFSefqNqA8/NgVhRA3hrYY6ZJuXwFlj9/XrnBkiSgAbd/M7QUlnS1Ap30
	 KutdsvpeUyz138ZFGuUhUi4OPbN2emV20EKL52o6EQYaxrs0EOMYl1idRCBmNIEhjfX94
	 Gw9tChx5VQSqXaetvzGMbMKcMvRKhbSNQJwN9cbMlp8PcAz0jZjHcaah4AXK5FwbnqmCG
	 JznNsQDA3KAkXO6qhiOff7H01XPl+WvQVsiKkWgZldPiZLN/oqy3mqW9bXrdTCc+nMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579593;
	bh=yGBqWfLRHxWf4DaLSrRdB/IO6bI0NYZAJ3ZRnzr7oWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uc/x0+U+Ze17QxdJtPs/Xh76b0Ogp7Wd3JNs30xSevHnrG+yMwMwSVK0/5FP96pa6
	 PwrmASA/c6gIHH4Nc0mQxyLUEKP3QmXwdZ2BWSrNCbo7uMBMQ3UIuAmht5hyXVgZpc
	 HHbk7quxWqvYp2gWKyYHOz2vXIbr/jFSORwk+05AUIhn9rn1Ipf6fBQcHFz5fMF1bE
	 zwVduOtI0Vp2YcqATngn5182KBz04tImi7eqPnRo2+bGz0nnqKQEhZ3cg2TzI6z/EJ
	 c77xVgWXumGp1F3WZESVfLxYpAoSmXddkBTe+tVqRhTXsGApcImhgFMX/CagHIGG6a
	 6j+DItJL3Iviw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F00A660697;
	Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A87291C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 67A39401D4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lBlT4iSmrXvU for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6625940127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=PWoSHfq0
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6625940127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:30 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so3583084f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579588; x=1799184388;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yGBqWfLRHxWf4DaLSrRdB/IO6bI0NYZAJ3ZRnzr7oWk=;
 b=PWoSHfq0+sFHMQBL3VDe9yt0mAewQ2S0bqP4AdM29vSPALyRYUgj5IF7WxGWmxz9AS
 rn5D4oV/5R7mK5swFXPzJk7f4cJz/vSQcxUSXYkwKbOtEP8Nl93LF3nmuSwwXZ5nutWL
 oS1QDMqfxL4jQqKElNtkKrXSl3gPDe6vFzhRjK8rIMcPNd01KJnOqFSubE+CfN+AQxN/
 43GgDroJwty87KNlmOic8UbwteJeth+JGns+nmZRb2mStWCfO4GS9SGh/+iJQItl4dsG
 4wQ+SyWbwPUAWjiOYMTk4RJV2yLz4ePWTBhb6+OGzZIk6WqMug1oeNre4GgXyamn/7Qc
 A8dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579588; x=1799184388;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yGBqWfLRHxWf4DaLSrRdB/IO6bI0NYZAJ3ZRnzr7oWk=;
 b=wXLfz5B7sPs3NibmqC6v16kQhW/0XppgkIXpuXZ9ITwCFGNfALWfGiJMcpnQXc2qTX
 rVyvqyb0WhlolTwX1SGtmEjY+ZMc/WKHJWY5+XPypVh3MzxgCTAFh109SQBjjAexhwAX
 xBL5X3epoIEOUk+Hhdo98cqCa075GagdyelnK4G4BVOtkcUdHvnbMel8RQ6eNlfLV37p
 ZYZftdC9oiOQQbeoA7cytGz4t0tWw2xg0sVDDIEvAG9OA8dRqAQFeKXgqw+DG3YvcrIS
 4jVz85aktR77jUYECVZhHBaoUrvM96eDZSfkc8nfiDeaJfJOgprD34D5c9961oVOA8gb
 A06A==
X-Gm-Message-State: AB4q+uHS+F8t+E9N2xlHAXveRCcQxovnCy9GYGetiO0ncmWiONdA4yHJ
 y7YcwHnbxPGaMdVeOMyLnXEtPU1jKD01PcVbnx9bKTyj8ZYqBHXuf4VzJqvz/ot2Aek=
X-Gm-Gg: AZFdTZcEBmnQ0gHHH+9MJsSZzEDffjOUeSg0Paauo07zf70gezvGb8L7bg1eTzVwqcA
 aBxfNzkCZeVlTWGX1S4wdhjiVB88mhgaZ/UMKRplL5pSaF9Db55YEZj4wb6LVUZ/IWP8tSmCkUa
 HpJg+WNWbpgOSN5MZ0tWXLfYb2kC6HDIhcod1+RVw8Ym1Z8stHukQj4N4LXZ2HgB2cVF/ZQUsGK
 10GBc6O3JyY01mSBdf+unTsHqQOV7OVp1HxWIt+Vis+EBUGKbo60Phfp8xp098rl+5XoU2IwMKT
 7BX3z9UXM13ic+TxqnSlZ40GqhW6E2gJcbS+Y3z3eGkl6WwgPG+SrdjWJ1XRH2McjhMtyBd414k
 9gpUZXCeU1o7S5bCsLoIqGhxUhnA3cu4QkctVz9CmOw/OUrPAMD1xfKwDyGVOFPZ/QBwljAVK5P
 NA42BkEPV3uM4WG6JQtO1oGFOZrYksG7zY9DX/ekDOQsmqiDUa6uxd8N+t+3vtUq80I+7W01IXF
 cm8WH/sSiWoDbAUnSizMqS1l2Yi2f51ZRWX/M/s7dAVS+TSBYFIwtpt3d+4ZiWqN+8IG6SBUWpk
 pyenjB+gazMBWt+H1k6iyljOGWcJOCD6jLDl9282UtTE4+rr1fP7ZS+X01P0mRgZ+FFr/p3++gO
 agbgUobISXZnRQ9a1eUbl7AOAzHG+h3FslqPDR3OuO3oc32GEPzFgTnCN11Qy
X-Received: by 2002:a05:6000:2510:b0:4f1:6e31:7f08 with SMTP id
 ffacd0b85a97d-4f16e3180b9mr9745749f8f.5.1798579588395; 
 Tue, 29 Dec 2026 13:26:28 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm42738642f8f.39.2026.12.29.13.26.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:27 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:23 +0100
Subject: [PATCH v5 01/14] env: flash: Split env_flash_load() between
 redundant and plain parts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-1-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

Instead of large ifdef in env_flash_load(), create two instances of
env_flash_load() and place them into the larger global ifdef which
selects between redundant and plain environment parts of the file.
This is a code consistency change, not a functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
[Clément: Fix the coding style that checkpatch.pl reports]
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 91 ++++++++++++++++++++++++++++++++-----------------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 31dd1656e721..862aef368c4d 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -224,6 +224,52 @@ done:
 }
 #endif /* CMD_SAVEENV */
 
+#ifdef LOADENV
+static int env_flash_load(void)
+{
+	if (gd->env_addr != (ulong)&flash_addr->data) {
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
+			    (ulong)&flash_addr_new->flags,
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
+			    (ulong)&flash_addr->flags,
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
2.56.1

