Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C259D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y11Bx9oO;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=awUmyTfE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7315186815;
	Thu,  3 Dec 2026 17:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B1ujKu37djXo; Thu,  3 Dec 2026 17:20:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FEB5867C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318409;
	b=HfXvJm0LfYLgX4/yVseoESOzi/RD6WZjMcyu/9yX3XqbvwWIOYdvJRo2Rcbg00mko7HX
	 ZWIHHlAeDUXwQcabutJo7zTtXXbZGfxFh15KG3WsrZnTZBR240wJ6LGmWCrOG1iv10BXx
	 I1ktpbyrZvEQVVcipnXpO+mjoZOlxIWzUle+rvMIwgYHE5s917XCJzf0IhoMonY80TBxx
	 4J6ts3XyIAW7r6mK9t2e0LghuEEbVjZ87UgaqTLHWPQ/e2k2F6a69DF7EVgrb84Al3wDG
	 sfop7rduCQQV7n/OaSmuaWHq1e5CfI1P5ZO4iirxuQKfNZocmqab5KenCblMdKGNT9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Mjds9beD7hNXw4N+7dAnHrvj+mEs383a9Pss5KSkwMw=;
	b=foHOs9tBhDLBRDXwMnW3kwa2Zyfqn3EbgTLAhnwbLcZ+M94RXp78Zz2sCfKw5ZRDBnkl
	 Mw391xrma50g/B2A/0+YlUQzmqUxXhBa8k3/G4GfNm3PkA1KO78n9Cy4qpsvjOJy8TDuw
	 UOn3cDw87POi0Z4wodQJaliL0ghwxo2Tk/vZ2R5Yw/ifIvDHjlC4ofSaVdfrplZxzW+2d
	 AEgrcrz+IAf9b+wwBSEpHM5GNRNc60JTLqRgatMqP38n90ZeEO1J0r+HuHzJg4SDTRkpF
	 oHfUp8brZpcNcyrtZ7OS63AKeQX7sFZKqDf6V23x6BSRABZwx0i/WKXPH+hMkUpR2pQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318409;
	bh=Mjds9beD7hNXw4N+7dAnHrvj+mEs383a9Pss5KSkwMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y11Bx9oOUNQLC+Ua3AUL3EcXrPvG+ddOf+bYJFIPLUW2Z/Y3IlwMKYMsKY6fQ9HcH
	 m56aNOVNFGjjQVoaB+uV/Xlj3FI2p7VEFyNzju6TnpkQtWJ3tp5op75G8YXMzTcF2a
	 gKBFPJvdDC/Ipsbm+xA6AXUggkzo0/pWxpvIPSvQQEYJCleM0tXlUakMTfJsXXwans
	 U/XkYJ0rOd2LV6eIAr17f1D5n6xP2Qxaf7Edh2/PjV88yIAIsjlqxvl/BJ16sYDmmA
	 LmhmIDfaL7YSLZIxX4rA23XgmfKz+saZUkVhJgQ24x53/C19UxuOtZdLs8jJ7F1Kvp
	 qe5wL8W/CO1tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FEB5867C8;
	Thu,  3 Dec 2026 17:20:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3896A2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1E76F6133C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugUlx3JAd6aV for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3445A61330
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=awUmyTfE
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3445A61330
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:41 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so48495e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318379; x=1796923179;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mjds9beD7hNXw4N+7dAnHrvj+mEs383a9Pss5KSkwMw=;
 b=awUmyTfElXAhL6BAyciJc/OPn7C3qlOpNT+FqJa5OX/nGC8yj++J4w8RUcRmSKXdkp
 Pm0CWKElWmZsUhJWVhrs7aUsgEQC7ZrXgS1QXzWAQ+kXKJMIpUqcEmG41N3myye6pOOB
 u1LJWkhEDd3Ho4D7ui9vIhTbCf2jfNcsGNYiQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318379; x=1796923179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mjds9beD7hNXw4N+7dAnHrvj+mEs383a9Pss5KSkwMw=;
 b=zhRMfA6AUK2UomX3ryrG1FzHcgI5EuQCRILxN6QavSy4hLREs9c1MNpnOuod9BlyQI
 GgmnHtIQ1aggYdR9hlTMR/Qd2kGeMJqMOT12PuuGVUSDOvTohLSm/CCPsVfFQ0bX/UCB
 zZbg5cfnClgcf0xVdD28RGWw9IYXQgJK4GcowFf+AuacvU9+9B60JDGMCg5c/p6jdnMf
 dfhEVo+gzk/G4cxxSVagATfXq8/UFyE3rHTjUzx3o5quCdakmS0DyeX8zV3rbFOBUcqU
 hRB/BLVT9iCf+pqlG8EQrvTrMbaGpD0Zi53KPELqn8oIm7p5DbRv5mvlL8FAYoVFWxcu
 v/tg==
X-Forwarded-Encrypted: i=1;
 AL+hErEl6CWg7gsnp7T+ZIz1503tXmTsT4J48tbSVnD6xuTDNQSnlw0Ie9elDi/+7nM9OcSFXNiqf/o=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/B5WCnbZK7uj0lBToI1cCsK3nPD6g3/xXKumVBl6bWP6kYKqsN
 cfu+bpjDih6yHVZtcVOHFAk2k56F2UDNEbDX2cLxmlg28CPxQKa3okDt61BWL/C6OCI=
X-Gm-Gg: AZFdTZfU6RYgj7ZmyZUYD8LAv+9F351Ob/NEfUWmnLtcML98zs0YG831sxpBDs26a60
 BXnbzVQdoWrlZ8DvOSycPqbGTzTQrXbzJFhSakzkLaxz2ToBfKvGjMxT5nOsLWmLt34Xw2FJ3xK
 bLHNoDieipgcORRF8XfTqu8M8t+NAgMMg3yHhchflhSS0VgW6b+JKe6UUFCNg1BNlOYZF9inML1
 FMI/ohrI8PH3nYhXxxcgKPQ01jtoJ4y2QZom9/eBm8+CdQxqngs9sIsAnTCy2ITZa9dAy2Xq0/c
 cG1mZKJrUse6GEku8m5GHu8sWysui7ofmeelELVgyCbErbU59r/At8/6oMuUZc/MCaEIixCjg2E
 CNmSfX6KjLBiOJ2onFwtagim0e9GCuKAKi4soog4TkqCay8PELKw8J6bqCPBbaQBGZgJDu1DHf2
 5GvqWU00wOSnqguQZROtKWllw2lvFlosDdNtLOlTjJ29s9GSR7uvaTZsSDNxUVXnsyV68ELXVKx
 +mwmPsBIxZYWeCIsUHo7zOuOQnmxLSAfCceOhFd89bkzaXqNcVSO1rQvSFm6gx/KNVdtxcytNSK
 vo942loJle0iq4BI1dgtdRIZVFieB0APSJ2nQYF7gAp80x5vkQP81d/HTgAkZcVRbD6mzIVMpqt
 Qr6s8cAswmJcPOVLyjIIBV2RlhUgXbxj6RohOrM8KKbo/LlDOqleqXbGT7xrxsuoyCfSUw2nNue
 SgBIbRCJ0Hd4wPUCZZH41ZmpqTAQ==
X-Received: by 2002:a05:600c:6749:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bb8880f283mr867649285e9.19.1796318379487; 
 Thu, 03 Dec 2026 09:19:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Kory Maincent <kory.maincent@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 24/29] boot: extension: allow longer overlay file names
Date: Thu,  3 Dec 2026 18:18:09 +0100
Message-ID: <20261203171852.62649-25-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The overlay file name is limited to 63 characters, which is too short
for the Linux overlays named after the base devicetree, such as:

  st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtbo

Increase the buffer size to 128 bytes. The structure is never passed to
the OS and all its users size the overlay field with sizeof() or
strlen(), so the change is safe.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

---

(no changes since v2)

Changes in v2:
- Add Reviewed-by tag

 include/extension_board.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/extension_board.h b/include/extension_board.h
index 0b9fb99ad7dc..f72db21441da 100644
--- a/include/extension_board.h
+++ b/include/extension_board.h
@@ -62,7 +62,7 @@ struct extension {
 	char name[32];
 	char owner[32];
 	char version[32];
-	char overlay[64];
+	char overlay[128];
 	char other[32];
 };
 
-- 
2.43.0

