Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D7A606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m0HHA2+p;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mpB3+aFy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 432164110D;
	Wed, 16 Dec 2026 11:33:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbl-T5IRe3jB; Wed, 16 Dec 2026 11:33:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F8A741103
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420837;
	b=Q+upOLcg4d9khg/YmzktIJ58Yb8mkgYnoot9ezmbdboANqNm0wocrLVNqnAAgdFokS8b
	 pooBfkrwVONbkyCOjZRnlOdVbHY3a4873i3/b17DI/JvnRiLTB9zqNa7oIFX0H6XEURhz
	 OxjTjcC+uQerRdUR5JcZIbQD05++Fj+oElf+8F45GJSAsJb0rz0eLi8SHkgcX0la6eGuV
	 RF06pl5g4fCOHm3Wusb0rhHUnm6XPp3oWfMMogjUgivTNQ+XHlhFG+tbPpRUjnQbi42Te
	 XCB6b05JtaOlzkIMlsCssD1wD/e2k+vzlB4HZVlb5M8VCEjsw9cZ5VfDI+WX/ArnKaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NE/lIKgu3sp3YG0/sADeEU3kLhDS4WYiOsU6g7IFV64=;
	b=a9e/1IlxrsZDjVqZ2N5TW1M3rD6ni69r084UwCobSU2yAmUZdhTElavF7QxjCOxHeozP
	 KQBoEjoJ0lvTeHDvS42c//VFGp+XekS1HvDia1Bycd8KBfLD4r1dfCHtOsVFIIdLb0X+T
	 2kF6MQn8Fi/Xaalw3FXNW6UIqK5R2R7MrjLiNpeZ2gvfIm/HmUtMrYB3ZB0F0IdkYDE7w
	 40ufjoGeWaNHxksG6kgA+8s88o7Beee6EZWptXMXITfXk/ZWlflYyU/bWG1GTXyGE8Kvy
	 GUR65hYd+bBVMKh2u5m3XXIi8xosNp2f9uFRR2hZNfrgrLJaiCxoB7/iD5BGmtb5cSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420837;
	bh=NE/lIKgu3sp3YG0/sADeEU3kLhDS4WYiOsU6g7IFV64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m0HHA2+pzrx31+s37BX5wgaChl0uzvDJvwghL4bkwj3MeSLZ5mdaJlCxZYNYxD8AG
	 V5E/vTXHTw0PeuAaLNzqzLRUpwtQNZujWv4vMYiZ9ee+9tckP46LcjevANPOp0koAc
	 ImO5pXZLMRLasR0SZNU1If8mRnGWZLEYAgeYYrV2JzxoWOjIh8fvqJU0o/7XHLTuZN
	 vAEi81HAx6jqybXRwy/nDDO3/CNVxXcRoXyyHeuwFBfuwwRKw9jSlJykoZ9L0+k7/u
	 Rh+AKh9ysYcNJPZkpxZrrwoMRUR2L0q1423X9eIYc1ESLkzhamTeLwZS8ab1CkRXzb
	 68GRvARixFcGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F8A741103;
	Wed, 16 Dec 2026 11:33:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D62FF1E3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BC44582095
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wAjSc7LQVRId for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF7CF820E9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=mpB3+aFy
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF7CF820E9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:09 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c526b7c6d42so26086466b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415267; x=1798020067;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NE/lIKgu3sp3YG0/sADeEU3kLhDS4WYiOsU6g7IFV64=;
 b=mpB3+aFy+7GIKEZKCgtxpuvGV9MGsPOkl4kgL9Vj72SAmFW653w1Ak8r8VPXB3PqPV
 BS8BJkicgqii20rwFHRPIvmdb6CGcXn3nrogWVmR7X7dqgfIe52+HtbPcjpkvCp8vXcO
 abNCnOW+ujWXZC0ZJyazyptHbWBUPkJV7a20OGpqGbR2m+HudPYPJiDhg+9zp0qikhFQ
 A0whi/YsyTRSnqxUZx6TiykP1cC6rUqbs4Kg6IqNdunC8ogHH0XMvX174Zdyv9av0Pkh
 789XayzawubYHdyrbViJTq0jOnNbYxInSraaWjhpFu1qWNuVtFjwM+0w/XQ7k+Z86F4h
 qHAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415267; x=1798020067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NE/lIKgu3sp3YG0/sADeEU3kLhDS4WYiOsU6g7IFV64=;
 b=l/ObI2uyqlHpIB9GcSTgjFzFiii/3ziksZuZtpWF+nKxCRFa1mOIkdS6YcdPHW0la4
 4hqKMHzSa+d8TyyUh97cSpKRtUQ2zYQsAwqCaN0aHLnm2YkPnj6t8wnTG/g27oBhzVtl
 XniP+fmcx10i8jVC9vawkqeBSvF89YQ5XCgFtPVws1j6AL3uDRx193mtwqBsl2s4LQp4
 Xxv3+f3v/XxKdpfsqjX5Adt8XWzKJDVdby4ozFrA8Q3WmpozKB1BcpSR0AQ7W+uR2Wpp
 q7WCJ8KdsdIaVOW5c41FcboiYI90uRK2QQXlYkPa3ORyRNd6BFafHaLGjP+BUMEuzKZc
 asJA==
X-Gm-Message-State: AB4q+uFT52g9mF0W4shIEIP2djFJPjZ7rx+Rhje23D4Q1fdPh8W/FOzl
 6Wn5AT5B3BmzmtF+PGglz/v+tW1m5TduHNBoBtTJxIqyHF1H2uuyDbgLsgh8+Jw3yncbdDOD4qE
 n9/fZ
X-Gm-Gg: AZFdTZePnmL8y2lwp7c/pIodxlGPMkQTdzMCRCAq6rVTdlMFOiOyCqZbuqJw9GPpo2X
 MR+fDRgyhh6BLoaBKGFyr5r/qbNaL6txoyneKHrDfWA3nFXZ9lqh7ehzfGvAtFySM8KDigtsW0H
 VU7mdwUUUWDSuqYN6mOB9oiKbi+sEsbt/0TVfACgNoH5wxdwhU9jxmbO+BhIomlKiijszpQhIIH
 X3oB3tVo31P+wV9L6icTDoGjT63RkbnBdY5og8+RwiF59jP0Qv2U2BoOO42yeHe+UcpPmjoyOTu
 PEjqZnDD3HZzRGz7qLDbCT1rR5pgbQFkHuJ5DAYJrx/CZGlqOo5/JAXpQJRSVFgUKyowlHFSnly
 hWT+zCLVIHSkd231imtxzqjCUQTZ1jtKKZDlGGP7X0/yVvZqwsCq57b+QZi5WrOC6C5331LJzhM
 oKl7rMgL60xS8OAOkd87zumXqx06Gr/LiYKZLzXN4vFY9NV4CZIWeKEvnwAUuOeWXcq4RLR7/mc
 +hIensx608C0Nf3+VSx8QcqBb6s2nHXFY8ZQ5zrVLIKGtCW06uRc2NevpKehCssLpa2rHgeWjxV
 rMuaeWi2FYiuBaNsFXr/iruAzG8PdggfXb0u3CYQhtrZ7WxYrUMHlp2APbpHeJhi0xe8Iod6t1I
 rNOejRGMJCGB4G5VucovFIOJv+ZjkSvA+HhPQMvtcTePHUh0a1WwO
X-Received: by 2002:a17:907:7848:b0:c51:4fd:1aef with SMTP id
 a640c23a62f3a-c566e5cf8b2mr198537566b.2.1797415266961; 
 Wed, 16 Dec 2026 02:01:06 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.01.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:06 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 19/33] usb: gadget: ci_udc: set endpoint capabilities
Date: Wed, 16 Dec 2026 10:59:45 +0100
Message-ID: <20261216095959.2079218-20-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

The resynced epautoconf.c matches endpoints on the caps field, not on the
name. ci_udc never fills caps in, so usb_ep_autoconfig() finds no endpoint
after the resync.

ci_udc keeps its endpoints in a static table, so set caps and
maxpacket_limit there instead of calling usb_ep_set_maxpacket_limit().

The names say what each endpoint is: ep1in-bulk, ep2out-bulk and
ep3in-int are fixed type and direction. Entry 4 is the template for
ep4 and up, those are free, so let them take any type and direction.

Tested on an i.MX93 board with ums.

Suggested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Link: https://lore.kernel.org/u-boot/87v7az6l03.fsf@kernel.org/
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/ci_udc.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 9291cf9e61ef..26c683448f4a 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -121,28 +121,57 @@ __weak void ci_init_after_reset(struct ehci_ctrl *ctrl)
 static const struct usb_ep ci_ep_init[5] = {
 	[0] = {	/* EP 0 */
 		.maxpacket	= 64,
+		.maxpacket_limit = 64,
 		.name		= "ep0",
 		.ops		= &ci_ep_ops,
+		.caps		= {
+			.type_control	= 1,
+			.dir_in		= 1,
+			.dir_out	= 1,
+		},
 	},
 	[1] = {
 		.maxpacket	= 512,
+		.maxpacket_limit = 512,
 		.name		= "ep1in-bulk",
 		.ops		= &ci_ep_ops,
+		.caps		= {
+			.type_bulk	= 1,
+			.dir_in		= 1,
+		},
 	},
 	[2] = {
 		.maxpacket	= 512,
+		.maxpacket_limit = 512,
 		.name		= "ep2out-bulk",
 		.ops		= &ci_ep_ops,
+		.caps		= {
+			.type_bulk	= 1,
+			.dir_out	= 1,
+		},
 	},
 	[3] = {
 		.maxpacket	= 512,
+		.maxpacket_limit = 512,
 		.name		= "ep3in-int",
 		.ops		= &ci_ep_ops,
+		.caps		= {
+			.type_int	= 1,
+			.dir_in		= 1,
+		},
 	},
 	[4] = {
 		.maxpacket	= 512,
+		.maxpacket_limit = 512,
 		.name		= "ep-",
 		.ops		= &ci_ep_ops,
+		.caps		= {
+			.type_iso	= 1,
+			.type_bulk	= 1,
+			.type_int	= 1,
+			.dir_in		= 1,
+			.dir_out	= 1,
+		},
 	},
 };
 
-- 
2.53.0

