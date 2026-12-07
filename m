Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BED0606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cxuBtsAH;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=APR77f5Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 472A780E6D;
	Mon,  7 Dec 2026 16:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cXlm4qUankDM; Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7B77180E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662440;
	b=AGO6neE637UGQrqziUWpS48j2JBvjo5Q40I6XmpAayRpT1gcEevEGp/Wk4dsXXW7KIrX
	 A3BQ2YTYWXn5ukfeKL+ZzzwPaYZu/48a9f/vukGl16cUSZNrgOkuD4zhctxGBB0JxMvmB
	 lJ+8EnG8MMaI9yEmQPQzBC7Fwxr1CREZbNG1rTucBQbvHtdyn0FFcbfyCbwdPQ4RcbYDS
	 UDaeZ2hn35OK8Ferz2rKwzpXuV4r5usft0RFvgVwuQrBzHdzkbegA09qAalJjYiWjbNQb
	 tJEQNm4UAwcZzCifRTeWZ5OBt6qn6Y/TkZu4fUq4EHuchyaB1Y0fKWed+kmqkQryYSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U1NESYJ312wMPFtqirzQCIaVGKA9K71amOjg5mZwHsw=;
	b=O0M/Rly8oggEDdQmOwhswgRTKSUxbDJTcXCjhs7AkkrPht7ISRxHd047H7rshl9q9iTv
	 oXEgcXsW7XinnZwQANs7k+7ZDXAYbDUQFwp1ekBOWjhOZPOfd3wkvUbE+9p8Q0g64PZi6
	 dsbsobJbWhuvyfut4FsCV7O544BzzIipBvsyqmzMhRX/etT8ju1lS9tNW/NLPJdlZoHBm
	 n5TPXsmJlur4fGIw697dlrPT24BS2NhELQEXGqVWvQ1NKUCe+UYiim1x7PIWinU1luw9R
	 SJ5IAIYlf2l9F+WTLjMVVkDX93ZwvOVIAow2r3RsMJnGHnMTfilSzTyoZAaH7QNAcIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662440;
	bh=U1NESYJ312wMPFtqirzQCIaVGKA9K71amOjg5mZwHsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cxuBtsAHmiWof6Ms4Q/9Akqz1ewrfq1Njuz2Jho4xPngTA5cfHgPwhywKD19tncyr
	 zY8XBJ4nAZI3gPebM+sru96kLkFvQ6hva7FfL7NfomwA1Vb56Qiw0vjN3wEX3YRNnq
	 WaSeNpFi3rl5KcnpCMFLfZMAU6gIUdpBbugGEDi94rM7nT3VLbLnq+xZMNxN9N9n0E
	 eCFu3fWUEGsjwP0XPS5SthcV2WtQYXXtImDyi9lULqVp7YZlX8pa3nHTAsl8mUfLp3
	 4Yg68oUec3ZwxdOUo0jtumnTvEv3ZIh/Gvykw+OF4wRif7zeGICSDxSRIoX1XUBD/n
	 VBlqvNUtZDkYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B77180E76;
	Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 298B6B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B2564010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iy-IW-HCGlRL for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 04DB540085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=APR77f5Q
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 04DB540085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:56 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso23872065e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662435; x=1797267235;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U1NESYJ312wMPFtqirzQCIaVGKA9K71amOjg5mZwHsw=;
 b=APR77f5Qh0PIJ0YppZLE9S4YMXBlMmyifEE+pmasv5Hrk2LYrxeQ9i3inuebLUdNaZ
 jvOCM4IjaL/K7lwu5fFmsDNHJP1q13f9IsA3dxwlkKPVaNJLbG6liwQQMGs6QrTNudN5
 wyFFMKNEbrGdWA5RWi8uL1+Y0WzGndyS9HPhE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662435; x=1797267235;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U1NESYJ312wMPFtqirzQCIaVGKA9K71amOjg5mZwHsw=;
 b=T4ZtxUJN4p/mmykiYUoiiZyMEi4FXX1hUIQ+6M7LiwqQIpYobG/pC+9/HHKkTbBs5c
 FQ/O5tzwF5BUR4aByzskbs6N567gEh2QAXKrsBM8ybV7gtejlU3LwwQ8MmPHosrmfVEB
 zYnzzkYzowGkB6O11RWBtCriGAeTwG+0ZkDzNAlUiJJxnG+4q8Qmt4MDQ4+k7Rq2QR7e
 VHWOaN9BWdy7V85ymoyNvyjxXLwIyyM3G4mSsAamAHP5/4SDVItrwEB45b2N/z2ZLaIa
 fpCMqyStMtUIXfav8W2Or/7Insvl975YtGf8rFhz0n1HMdCdZawJtJgWjoLb7dIDxNrs
 PBQw==
X-Gm-Message-State: APuU4Z+yLGhnykM6k9UzIwQ8BnOlkZZeYXfysdTPPnPF28zf2JUQhwD6
 s01JAaLS+vtAUV94TGl+704XzMkAvKMnG9XfmvKLX6b4kKLG52dKVUhEQD5sHmah5VoLQLkjLnK
 r3SmO
X-Gm-Gg: AZFdTZfsw7KTGeMpem4Kgi+y3ntJ3NTsfuDCvL0Y39+WEMFxWzpPuwqpuaOL+3kBbO/
 ei32HY+E32YKfh5GMhr+MvlAej+OHDnFoPNmp/SRaQoxwraS130yqKOj8pZ5A85r7PUKTAAt7Uw
 pqQBV6SHYogGvypRChY9Jc7dhQkWnkJM4zGDiTZfLxPtdGAXUu9rmW3EnV+0Q11g1NjeQztW+p4
 BpthPbj7DMT9nNytBZr2WwMcFekOVN5oaZslUNFKOqGP0MAqq4JOqfFGuwY6Ro6NJtz26jzBM7Q
 lxlyOa90y1TXQ6KzUNNd4vuH3Dbn8FFuqQ0T4yiGPFDag3Z2vw9mTn+QGb//F0Z0+aULdgaWL5r
 GARZ2poRL5dCFGK1TyTpXY8Va8A5jTdRx3JvmiTBhQ0Xt26w0JGEq78skqmbl/ngDYfqbtpbDq2
 ZDQaxyJAs+OVFhhxJT13PV5SShaVqqxcp6WILtM26X74dDQyJB6U3p+BtSCv4Au8v7GmoA0XCN5
 IEFXg69rud8vCPEoiEsWhmqlPsoJBOeaSvRMsiJ8DeTbKmwcfjB4LyLt6Lbswn7bsa2EQWgxx5k
 KxEUK2W9/vZJmiTKU1p/KOTAoOF5paEJnSsOZKBwEeDM8HPjTVZbl3EY4dDXN2LEQtDpVYHYzbV
 VbtDhagV8kUP20J4m1dqbKWVrIhu5KbLjpQTn7bSTvTK0gyFIPw/QTOLZC4owyQBrHuhszQfpO8
 NrKQaRErPguZomVgHhkJCzddKOexA=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bbeb8d0de5mr209810065e9.28.1796662434774; 
 Mon, 07 Dec 2026 08:53:54 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:53:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 1/6] clk: ccf: enable the critical clocks when they are
 registered
Date: Mon,  7 Dec 2026 17:53:37 +0100
Message-ID: <20261207165350.1402014-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CLK_IS_CRITICAL only prevents clk_disable() from gating a clock. Since
nobody enables a critical clock, its parents don't account for it, and
a parent shared with other clocks is disabled as soon as its last
non-critical user goes away, e.g. on reparenting. On the i.MX8MN this
turns SYS_PLL2 off while the display clocks are set up, and the system
hangs.

Enable the critical clocks as soon as they get an ID, as Linux does at
registration, so that their whole parent chain is accounted for.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Add patch, replacing "clk: imx8mn: Mark IMX8MN_SYS_PLL2 and
  IMX8MN_SYS_PLL3 as enabled" with a generic solution

 drivers/clk/clk.c            | 15 +++++++++++++++
 include/linux/clk-provider.h | 12 ++++++++++--
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index b8c2e8d531b9..1e735c8fb2b4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -13,6 +13,21 @@
 #include <dm/uclass.h>
 #include <dm/lists.h>
 #include <dm/device-internal.h>
+#include <linux/clk-provider.h>
+
+/* Let the parents of a critical clock account for it, as Linux does */
+void clk_enable_critical(struct clk *clk)
+{
+	int ret;
+
+	if (!(clk->flags & CLK_IS_CRITICAL))
+		return;
+
+	ret = clk_enable(clk);
+	if (ret)
+		log_warning("%s: failed to enable critical clock %s (%d)\n",
+			    __func__, clk->dev->name, ret);
+}
 
 int clk_register(struct clk *clk, const char *drv_name,
 		 const char *name, const char *parent_name)
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index 366f2d968a33..c09f56b2b57d 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -15,17 +15,25 @@
 
 struct udevice;
 
+void clk_enable_critical(struct clk *clk);
+
 /* update clock ID for the dev = clock provider, compatible with CLK_AUTO_ID */
 static inline void dev_clk_dm(const struct udevice *dev, ulong id, struct clk *clk)
 {
-	if (!IS_ERR(clk))
+	if (!IS_ERR(clk)) {
 		clk->id = CLK_ID(dev, id);
+		if (CONFIG_IS_ENABLED(CLK_CCF))
+			clk_enable_critical(clk);
+	}
 }
 
 static inline void clk_dm(ulong id, struct clk *clk)
 {
-	if (!IS_ERR(clk))
+	if (!IS_ERR(clk)) {
 		clk->id = CLK_ID(clk->dev, id);
+		if (CONFIG_IS_ENABLED(CLK_CCF))
+			clk_enable_critical(clk);
+	}
 }
 
 /*
-- 
2.43.0

