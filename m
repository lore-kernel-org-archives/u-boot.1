Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6346F606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 09:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=izg47pxE;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=bu8u7SpP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A6D060670;
	Mon, 30 Nov 2026 09:40:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FV7twa7miJxZ; Mon, 30 Nov 2026 09:40:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 756E6605F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796031640;
	b=JTP6YElbSrweIIYNFbvqyJ3AEy11H8sgAcA2vuII5wIZlgK0cehaUkWB6Xm3uxin7j6O
	 ovHEYKmB8xxD4oaoRDq5ret7n/CrcH1hYP405v5Ct4HYoaKwVtLHxT4iGE7mIBbbs7TLt
	 XNfpEE9bJ6t15VYYV5XP1z2ULrzI6uzG1Cvxor1E4ITmgdZIzd03W50r3IF9VSVz3llWh
	 ZAVXivG2IOJEaacRonXjod49F7vSYL/LzPS+7DOFc8XixEYyik+i9Pb3QZh1poIqRi/PN
	 kXQLlHq/eTfP1T6yhQDajhzpSmB7dicRzmbXbnKOsg0yNxTCnlqes82LtZVO4Sk+hzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jJRT145VRPVH2vNOOnRyiJZ7vtXw0ci9KeF6B40OAVU=;
	b=Hno6iOLE0hxGk0QbLbXz1xvjUQNzYzkK09aq+/0hAeR8trOKIMNOOK0djsSvXywJCN3i
	 XKTozkw1vG2VunIx+W1hwBPjVJ05PtYH6YuOfwUIRhdp6rk0uEg6YFNTM+BEcmQ19Kzxu
	 DvNYvu/WaMCZJxfLhwqKxcnBcTU54mAdQefG/A0ZJYN6b8l5V5bz/euu9ViaiRLD0MM34
	 4zTOjCC64uHAEfrmXNZjewtke+znq81UNfDgqX6MKetLEZB3C+a3xFRK/klX3EAEuKuCs
	 3CgLjRtDU544HmC1Z+2QNsk8leMJrAK4thEPEPVTJnFgZxeSotPGbWrlQEudSziikhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=freeshell.de;
	dkim=pass header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=bu8u7SpP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796031640;
	bh=jJRT145VRPVH2vNOOnRyiJZ7vtXw0ci9KeF6B40OAVU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=izg47pxE3KiyT/kdlf7pKKxJpN9Gte2t4vnFqZWL4xZgiYmsLc4obZy9hxcEOVCo/
	 0UVnl93hFV6OAKyZmBiHIx4+M5EFOt4h4gPyTMmiJycF0HXKwK5ck0CJ9JZIyWnPVw
	 tz/zxtXt/u+FD3cx2xGZmkNYt8PGPCrPoFn/adpmntWCoxPUbOIoQnhwvqvcYWiu8S
	 SMfNOhVhVHE7G/9c6cdDsYo9yWgqk4mVm5sEjU6doIysL8sCdRBTAd4HddgrTT6ilX
	 qSrfxfgygd3oAOUcnRfTzC0T7DuBIczEjM1KNaiYACIQJ+eY1Hj8JChxxU290L4kcs
	 dVfHpyp1OAPsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 756E6605F5;
	Mon, 30 Nov 2026 09:40:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A5517712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:40:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B1B1605F5
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:40:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f8xz4DCGyVKC for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 09:40:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E47A7605E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=bu8u7SpP
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E47A7605E1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796031609;
 bh=jJRT145VRPVH2vNOOnRyiJZ7vtXw0ci9KeF6B40OAVU=;
 h=From:To:Cc:Subject:Date:From;
 b=bu8u7SpPEZO9imiK+IeQGURweDOe/ZuLGCOFaNYUeFCIWGG5wt/bcxTjbXYZl7uv+
 INIzbe7w58HgXhRaTONIBF28BWLc7ed9OJ+dPML68Wx5tYilP9hCV6Lxsh23D52O3E
 KpEPZ9NeyvOf5eZ0XAHXjgPNaxm+SnlSjNJbQRdZNgxL/ODa2b94EUWKHjdAK0z4ty
 l209PbxqPrHQDijgYjIR4zu9k0Y5hGwOgJBqPS3XE3UvkSoiSdWr0wMD2EYuaI+qZG
 6YJg7ru4AIsIaqBauNZkgrSZgpdmqPdobJxgrLFcl5EQpVA5PV30CZjervPZHejdqj
 8owkgPOBpkmew==
Received: from hay.lan (unknown [IPv6:2605:59ca:364f:d400:6ecf:39ff:fe00:8375])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id E9A91B220131;
 Mon, 30 Nov 2026 10:40:07 +0100 (CET)
From: E Shattow <e@freeshell.de>
To: Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>
Cc: E Shattow <e@freeshell.de>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] board: spacemit: k1: rename configs/k1.h to
 configs/spacemit-k1.h
Date: Mon, 30 Nov 2026 01:39:12 -0800
Message-ID: <20261130093922.98034-1-e@freeshell.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

There are multiple vendors with a "k1" product so let's prefix this
global include filename with the vendor name.

Signed-off-by: E Shattow <e@freeshell.de>
---
 board/spacemit/k1/Kconfig               | 2 +-
 board/spacemit/k1/spl.c                 | 2 +-
 include/configs/{k1.h => spacemit-k1.h} | 0
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename include/configs/{k1.h => spacemit-k1.h} (100%)

diff --git a/board/spacemit/k1/Kconfig b/board/spacemit/k1/Kconfig
index 1c615f89b641..cca78b3bba7e 100644
--- a/board/spacemit/k1/Kconfig
+++ b/board/spacemit/k1/Kconfig
@@ -10,7 +10,7 @@ config SYS_CPU
 	default "k1"
 
 config SYS_CONFIG_NAME
-	default "k1"
+	default "spacemit-k1"
 
 config TEXT_BASE
 	default 0x00200000
diff --git a/board/spacemit/k1/spl.c b/board/spacemit/k1/spl.c
index 50f9f399a0f6..48f9dbc6f7b0 100644
--- a/board/spacemit/k1/spl.c
+++ b/board/spacemit/k1/spl.c
@@ -9,7 +9,7 @@
 #include <clk.h>
 #include <clk-uclass.h>
 #include <cpu_func.h>
-#include <configs/k1.h>
+#include <configs/spacemit-k1.h>
 #include <dm/device.h>
 #include <dm/uclass.h>
 #include <i2c.h>
diff --git a/include/configs/k1.h b/include/configs/spacemit-k1.h
similarity index 100%
rename from include/configs/k1.h
rename to include/configs/spacemit-k1.h

base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
-- 
2.53.0

