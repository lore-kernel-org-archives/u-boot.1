Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690FA606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y1pvT/NW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3838E8236D;
	Fri, 18 Dec 2026 14:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w6yfEdmyuJAZ; Fri, 18 Dec 2026 14:19:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A999382352
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603578;
	b=D9g17G4EK3pZfgVTF0PwdO5PLpVXf0iOAQiDF7RDTNTroR9roRbHtQzte7HhvLem0uAv
	 c2Fl8wa5a2JofYYByBYtDEfiUeWiwWPdFkMhM00GJIICMvVLVb3NtFyN9B8CxYmNzR5LJ
	 pHJ8B/mpgVWGBqHSca0+I8N77pbpuV2zkbkmTlJXossW/TUvRURfknoiAPtQA4jHaq0uO
	 rZINlIwqYFea1oOG/foY8R5CKu4QWSoEv1Ui1UMv/jNuGXsVqItb4+BnpqL/KV6w4p4lU
	 T+j+ctlIDCg5Z1/g713dJG7xYUNJ0X0Yn2pDJNL3JBBiKEkaDR9WaRJbOvcqgHQZJuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u09o33TpIZx2gw1Gjy1R423frzbZdEWOWfjrProgqqo=;
	b=Y+hwHBUyI7NxmuwnqNYq9jRsHQGqsZkiZ84fSxBvZ1FCrCNy3Zo9iAeEBJpROKc7Yvqx
	 uzrLRFdKXLjuMDyak7UM+SuxV5bPGoUQQMFSXFTakHX+mPqBnAOjoy++a9HynwPxgTswk
	 jNEcm3+LpSe87hsbZWNF5KGsrczpBjVbZLcuyTqcaLhEts00OOcIrZXEt1LRMR1Ftiypl
	 wEm7e7ZqMWJ5qWHizcK53MQqmdi3KYjAaxkvy8HfIt3CNf5ThC7MCwFS6SYqS3qOom3np
	 LrxJMofe4iFUCoRFxLbEWfpEr1JyCSPRrFikDa3BDfuyNxnO2lA4gKSigZLx4SscoZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603578;
	bh=u09o33TpIZx2gw1Gjy1R423frzbZdEWOWfjrProgqqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y1pvT/NW9hZwK+0eJKTEPXkrFNeGspZj3gawgB+UsONOVtKZPocjMID0cTzxSAFFd
	 gCk4QIsYXQN+zMo14FbUpgTWOO4rWzVbPmvCI7mqA8vLrO41A5wnRKa4qgNbqPKWmN
	 jE0EaSnGiieHYkZDs1zGjixHZ/utHitl8Xj4j5E+60oQUR9xr09/EQ5SE4gKXIfiGk
	 JPuKh8U8rh4quRZOaEm9c1P6mCuhT6CNaW8DAp1JE4jLf6sGBg7RUxIGgyDAV0Y1zs
	 qLtJBD/PJuBwr64qhYeplSUuRES8QdZSJ4mzIKM+V5NF1f4qnT1jTC949kSEUKaHTj
	 uo8Nkp6sVzf+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A999382352;
	Fri, 18 Dec 2026 14:19:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AA61FD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9045640E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3PldBUM6-YV for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8A3A40E89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8A3A40E89
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:21 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1C-00ASNf-1p;
 Fri, 18 Dec 2026 14:29:06 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 01/16] timer: sp804: enable the clock
Date: Fri, 18 Dec 2026 14:28:44 +0100
Message-Id: <20261218132859.1113365-2-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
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

The driver reads the rate of the timer clock and expects that an
earlier boot stage left the clock running. Enable the clock in probe.
A clock driver without an enable operation returns -ENOSYS, which is
not an error here.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/timer/sp804_timer.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/timer/sp804_timer.c b/drivers/timer/sp804_timer.c
index 1ff1fb15f91..a36d7df8d50 100644
--- a/drivers/timer/sp804_timer.c
+++ b/drivers/timer/sp804_timer.c
@@ -74,6 +74,10 @@ static int sp804_timer_probe(struct udevice *dev)
 		return ret;
 	}
 
+	ret = clk_enable(&base_clk);
+	if (ret && ret != -ENOSYS)
+		return ret;
+
 	uc_priv->clock_rate = clk_get_rate(&base_clk) / divider;
 	uc_priv->end_value = U32_MAX;
 
-- 
2.34.1

