Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47B9606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o9K4PbnJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6550F8237F;
	Fri, 18 Dec 2026 14:19:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AwGTzTqqKTPM; Fri, 18 Dec 2026 14:19:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAE7482362
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603580;
	b=ShlMf+6R/8EnbHAWm4WaLQryTev+hvsshvTRGR0pPnfFexDqtptASqtY6DjA4a70NS7R
	 IlepLX6heXAzP+tfWNU4jRiJ3u3b/CKHrdNNU9d/UpqAo38tz2wHhG7roQ/EDdtNJupGp
	 OW8cJs3cmTzv9nEpcVDZefipg1/tweqj9j8elxx6Q7SXjYp5l4pE/uiN8gVVeFTLGvrKF
	 tc8Z2mp0D1I8FLdso0ZOsuB6Yh3KviHwFdgXWQYqgSfPJoiMdRXNvqYdy70K4zrRGTXI/
	 ZBoW9GCJ334fuuTz07M+1rLhLOCuakYv8VEUqHWL1FFvJhl/vsRaB0XjCItQ8wR6a4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3wZnOrFrBaxTt+HvNIYilh8tC9Gvt5Q6Au8kcw1LnU8=;
	b=VO1HQM6kZyozlDuUdEgL1AD+tZoXUsT/AvrEKYpwjxW3FKOQiYd6e9U3IebcsHvAUhY5
	 Cgz345bv4uB9mkShMm0oWeaPJ/v56Ow7xnOvm6tVOifKnZRDKt5987BkRcpHeoc3hnkMl
	 b/r9S2rxXH5sm5MMujiavKxp5x9+f+SxPzTJZm7yltCM3RYR6PybkMdYUb6fmsh1qcgp4
	 INh+0lDZLChrT3eerZ373m8L19Vott6Q5QYUnIMd4g4jc6XnBvaLMcaH4SMj8VVQBiyn0
	 uwoYqB4X8Lj9VEGOpcwCkbWhky6ssj8ANYciToA4cg5oUl8aKitjgCAkLpSux3hVxGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603580;
	bh=3wZnOrFrBaxTt+HvNIYilh8tC9Gvt5Q6Au8kcw1LnU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o9K4PbnJ4NOYm1/aRil1439qXQePDbV00jwFiVcXmnMXslVYhKYSEdXv1Zk0h32Df
	 yMJA49VWyNKcLzjjT56IPSSlPs4l78p2+f0G4VOusgy6TGpeRGDCRN7F6D15GbqwJG
	 48iiF8c1ePl2jGnESVPGjSnxs/eAZIYjV/0ZLScjPA5iqcibY5nH6uCBCeJ5rA+n3M
	 tx4FzhRRGin0M0oJBI6qMAVMzlUFZ1YamJtkVgbgeBeQGJru/iKS7PJB6YuNiP66xu
	 oFFQjNav0d62z0DHeKL8sOJhc4HIz3ghuPzECir2ieTMzJqJOSjRcmeKf/Aj5X8YdV
	 wHgKvxzh2z+Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAE7482362;
	Fri, 18 Dec 2026 14:19:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05B42D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EBD5D40E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 21sjwA7YtqTl for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C27A40E89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C27A40E89
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:24 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1D-00ASNf-0q;
 Fri, 18 Dec 2026 14:29:07 +0100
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
Subject: [PATCH 02/16] timer: sp804: handle the wrap of the counter
Date: Fri, 18 Dec 2026 14:28:45 +0100
Message-Id: <20261218132859.1113365-3-john@phrozen.org>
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

The counter has 32 bits and the driver returns its value as the 64-bit
count. With a 133 MHz clock the counter wraps every 32 seconds, and
the time then jumps back. A wait loop that runs across the wrap ends
with a timeout at once. Extend the count with timer_conv_64() as the
other drivers of 32-bit timers do.

Fixes: 731d108dd070 ("timer: add SP804 UCLASS timer driver")
Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/timer/sp804_timer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/timer/sp804_timer.c b/drivers/timer/sp804_timer.c
index a36d7df8d50..3b8c00d5152 100644
--- a/drivers/timer/sp804_timer.c
+++ b/drivers/timer/sp804_timer.c
@@ -36,7 +36,7 @@ static u64 sp804_timer_get_count(struct udevice *dev)
 	uint32_t cntr = readl(plat->base + SP804_TIMERX_VALUE);
 
 	/* timers are down-counting */
-	return ~0u - cntr;
+	return timer_conv_64(~cntr);
 }
 
 static int sp804_clk_of_to_plat(struct udevice *dev)
-- 
2.34.1

