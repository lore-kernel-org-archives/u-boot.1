Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AA7606A334
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gU9hdcYD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GErNwQxN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AEDE810AA;
	Wed,  9 Dec 2026 02:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAI9vOpaGkev; Wed,  9 Dec 2026 02:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6EE788107F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782661;
	b=plrV7x50MoS0ciF92XQJtW7YIEVuAQ/TeEXVGJHhfNybRMYBuTknLnSU1Opaq9VldlqK
	 ZMavWXPvWAkiYV7wim2RBvYHkCsbhJAalA+3iSHxAjd5ZzcsfIJ50u2WyCgiOyR/P2zdJ
	 N1k4kzrI72c1ZRNSL0NUqguznc36vBnwCMU7L8kP4txlvedkdm+Ld0YKbe6GjOCQOlULo
	 uLvqhasT8rMllUZ7JWBDi+Vu+RWCDG5mRq8AbfjtheE89VpAhWW1cX+rJCDIIzullW12R
	 J8zt3tteIwaSAIjcTeT5Yuf85/EGpq+w3fcKFeTP52tBttFzsRZnc7WOBB8fEav14jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8G3PvvVfFxLK44XVVzkrvhVL9+lKBi9dV+KC8DQtLuY=;
	b=EiV0UTpPVuHlI7QVYxYtYG1O1x/CMRVkCst8eosC7wmSWBl19EwWtR3ApHY0mH5S8cGi
	 EuDerBU6Ovs7ROTvceWZguvqXzOKiTKPcQ2ZbboPhv09C36bzKZTfWrrwPIcg3nWT5td3
	 iM8elP87b9OR9DOwjLMWJm10UFbhPwXkkwOcqKrVPK9nJudPpNJoW1KEQGsA5trZmPCLZ
	 Vaorjzw93UJohpCy+9kqHUsYMSH3VTsTH6N2y7Ud5TZRuiY6MjfCqwk9RirteViYeMG9F
	 GZ/WOvIFAXIjP180IpUygPzZchmKirg5ruPeiY7x1+tzxg1bt70HlhGj+FZAtXpVHAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782661;
	bh=8G3PvvVfFxLK44XVVzkrvhVL9+lKBi9dV+KC8DQtLuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gU9hdcYDuzXUVOcB2BIvX+GVdPAfOVQyQvduXwUu2LJ0fX84d812sTDUEJW8XDJF6
	 RetyfsxJNIrVde22YOkIRmF6bqk7P6XOjXaFXRO2aFCKv5vXSjkcG18nLIBiJ2rjSf
	 y8CEMt16gN/AF7MfeKdENqBz8d+S/8swrO9EnrQvQW299A9CjWypBmJxHT5X9l0SWo
	 5M2nX4WbcoWfEYHsR526MosKaWRAqHu/BF612IYs8RNfUXojXg9msdhC0gOj7KCGmr
	 65h+3b5eLPt9pq23bDeD4gHTDMuoP0oyGd4IthCyHXKN7kRHfHJ3XEkZkRvsYVYw6j
	 VjH75ZL2FJBPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6EE788107F;
	Wed,  9 Dec 2026 02:17:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 22EA41C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15355606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MCaPG_fB9vLU for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 053CB60698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::79"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::79; helo=mta1.migadu.com;
 envelope-from=peng.fan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=GErNwQxN
Received: from mta1.migadu.com (out-121.mta1.migadu.com
 [IPv6:2001:41d0:203:375::79])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 053CB60698
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:22 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=+rPwPLXkqDjt7R5GtHJzRpR7sMqMVyLnkt7rSGyxNlU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796742200; v=1; x=1797347000;
 b=GErNwQxNHnRDTsx1Rje7MDW8zzwH6Tzq+CQqeRrFUmtudxgBTx7pS6ZVujJMIulLv3SH/XaY
 JCmFj6xqGNPtXMVVgosMLkc9sga5mHLJK91lGQT3wRzWF1HUEsVrwzXrFgf6lkv0Cf3fNSsu5+F
 Uor4dNse02Q8PZ+vn/mVekdQ=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 955edd973edccd91;
 Tue, 08 Dec 2026 15:02:17 +0000
X-Mizu-Trace-ID: 955edd973edccd91
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Tue, 08 Dec 2026 23:01:51 +0800
Subject: [PATCH 2/5] linux: add cleanup guards for malloc() and kmalloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cleanup-api-v1-2-564d6afd34d8@nxp.com>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
In-Reply-To: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Bin Meng <bmeng.cn@gmail.com>, 
 Torsten Duwe <duwe@suse.de>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

U-Boot's malloc()/memalign()/calloc() allocations are released with free(),
while the kmalloc() family is released with kfree(). Add both scope-based
cleanup guards so drivers can use __free(free) and __free(kfree) following
the allocator they use.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 include/linux/cleanup_mem.h | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/include/linux/cleanup_mem.h b/include/linux/cleanup_mem.h
new file mode 100644
index 00000000000..9221d073814
--- /dev/null
+++ b/include/linux/cleanup_mem.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_CLEANUP_MEM_H
+#define _LINUX_CLEANUP_MEM_H
+
+#include <linux/cleanup.h>
+#include <linux/compat.h>
+#include <malloc.h>
+
+/*
+ * U-Boot's malloc()/memalign()/calloc() allocations are released with
+ * free(), while the kmalloc() family is released with kfree(). Both
+ * eventually use the same allocator, but keep the guard names explicit
+ * so that code can follow the naming convention of the allocator it uses.
+ */
+DEFINE_FREE(free, void *, free(_T))
+DEFINE_FREE(kfree, void *, kfree(_T))
+
+#endif /* _LINUX_CLEANUP_MEM_H */

-- 
2.56.0

