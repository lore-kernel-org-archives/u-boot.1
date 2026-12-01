Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C58606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dJR79r37;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BnJO7DbK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 441B660A74;
	Tue,  1 Dec 2026 16:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8nAsoWUkORdd; Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8978860AC5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143939;
	b=D7Y0P7ViYg2fdNA1zzQg2VDmrKumWeJOFwHe+ZowI/asAhqd2T3xKwk+Zr9J+fx2ruLy
	 EamWImkDsahxn72ekLxOwJ8TecSU6yuUvgW/s71ddejxdmNb8gskutDh2LNU50NCP1qoN
	 A5d6Yu38BM2/K3MCuxhVw3vUs1WO8+K97JB0wsweNBFpLq3n/qUN+TidV0ONsaMKMWKdE
	 ePXQWIhnEfd4W3b3P/4zQpsbT7KqBiPYa6Lfupvx9oSaaVDhJ1EXUE+1kzWbyTWIuQ4XC
	 jyUwSIs8uygYeW07Ebfdd1G+oNon2OEya2l9rS+vmaLWC88kPc1OcBE7qReX6gzDcCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143939;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=iH6XsU0EDVU1wi2x0EqE8ShnAb56J0tFAbnzIqYVWsM=;
	b=iie09HN/Nz1rMzocVXgNNLXin2d5xUdIKjzuL6fMwbkDd4HwDT8lN/uR73FWY6wlyOAN
	 R3XtCBzQM5rtMJvjwHadYTQhbzv5VsMebj0Iqjdn5J1xLWOyARQ5zNpcAltkyeKfJufc9
	 W2tRFl3wrY3zbzVx0zksl1ABMwTmMmIwc9n2m/FHmesInlAIc1Ew3Pwtk6lHVYhJ3Z+GN
	 EOXXzY4+xegIyKHtwhbe2tJBJF/c/OFb3YC9aYBLC7jzymeylR6lR9Ah+bomdmKOwhjfR
	 Slcmi5e9eV7lcOqiRQCa2GRTZ2vryCdteH42hDw2u81uko0KFUuU5d0X/eN/DeAqVUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143939;
	bh=iH6XsU0EDVU1wi2x0EqE8ShnAb56J0tFAbnzIqYVWsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dJR79r371MxOEx/cny2SkPytxR6SVEKLZ7vgFIP4oRxqD+8JxmJAmxOHz1tq9h6Eu
	 WX4MVZDlLncz/6Tha4WSa9MZzUZV5o+kQS24ryBwSLcDEHIfCZtRQTDGeXMaprdRkT
	 S5fKiJ9lbCMQFh2ZnDYwmrLcj9AstoQWxsiMAJ0Gj8Ozk+q8UZglWhvOh/CG9iuYwF
	 CU+zu+QcBCBlbWD1g5/aqVm6YbosGlLM5jf2ZP4DFeJqNq9eWWYydkZApBLNW0OaJy
	 IzpfidyxX59qVLWve+4fK5OXCreRE1Mnxz9/fGDAIh5xguvZtbyroxaTHKjT/VP7qm
	 pdhXMSJTwpvqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8978860AC5;
	Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EB42529
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 112D340384
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7O7Pq_yaScPj for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 355B04038B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BnJO7DbK
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 355B04038B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:15 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so10797184f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143934; x=1796748734;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iH6XsU0EDVU1wi2x0EqE8ShnAb56J0tFAbnzIqYVWsM=;
 b=BnJO7DbK8Uq0bQf2Et75e37Z4d+snbV/iOabj6RAgt+wJ0pPXhJXoTdceopHJaQ+qU
 871ThSyXPe4qtDdwGpSpEOKZ56JAk/2kbj8guI/c8c5FSwEuS74ebLBcm9PYfLFGzdmz
 7WdiufX4mBgVIOe8X3LEQWKmw02WPm+mq9X2cBWvDSoM/OcN+lxhfeQ+FUcI8rpIhcFE
 XW/sLykshORh1Rh+z65DUuSO87d4OFnvsoS5aEywZoAAJIs+yA4Zf1qB6Dt9jS5AQUzr
 rqayv2YylFo2SOdV0yviehnFZ4EVc+YEqbs/zbVtzeQIVjBJFaX59CLmKhnbmE9Warpi
 6IJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143934; x=1796748734;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iH6XsU0EDVU1wi2x0EqE8ShnAb56J0tFAbnzIqYVWsM=;
 b=G6JPslGufh/jPuDidKBEsaLtkNS2UXMOk5hoQXEsIJ/uJ802x3qBIFpUq0uygsDXhJ
 XHMp8KOQPjNScWand3QJcnsWxsHd0MsF62gDkgy5+PeNtUjcY+eBNiNjGTIB/koNxgtK
 NV0GHktaFaaFdb0cn1Mfb1WMowJrWAVmqidwWGCY512dCndzvpnXPj0D3/xmjxsiM4l1
 nbI2bpoexPa3bzfK9LjhEt7ZacLIN4S6QRb5TpdgUQhqYqsRhzGX7eojBnqrvjF83obf
 SbOR7iD8iPSiHeSRzI1Ek/LCTxu/BbiCXZcU4LjaDsQ0mAERMl7XbxYsyaC10ZIypy1K
 G8ow==
X-Forwarded-Encrypted: i=1;
 AL+hErG7oPkLS52AssdA7ofYQHjE5ja/AkLAIj3CpLV5SiuDIIhUiCwCCFKlG8d8OE9+gtpxJz7+XIY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8rDSIqVpZUHW4NV12NdnOYNbJwRI4V29nps5NJv7uC+4lp6uyU
 9ns5P4HHr9akQ8pilPfTVzvDEI0OYLWaHoqXsTY08YogPrnVFLYMiLNq6GfDDcmQnzM=
X-Gm-Gg: AZFdTZdsUyBO5GDGvGLg2v+w9x56CrMV6NV1Qk2+wHtxvrck9/ROUmmAGcG1iXpvcp1
 exQg0qS9Nzep3sVRT9OT5/hRhiq79hVwvIYfIk1rpezEyK5sZDb4d4kRPhTwYB4eMS4AD1ROcSC
 /RhUpnZrBL3LuQ191PdMAzD89KyZocNURcOdiWWzVrXe+M77OEdqXF39ECgiueIEuQHbJ6FcctG
 74RgyOV5iNLdoxRg8LWLGHHYDcn4dV16W8b4zT09aW/EbNB5Z3HDCbDTlgq6luoL+KrC+QVgjVZ
 CX34D9nMe4G7p7A5zvbCUcf/LKKnVlnTb1Oa7v04yciJyr9ollo0uyncDsCpm5HWJatzxpm7FO3
 qe3NqYCnJ2Y/Km+jdo17mk+HV72VksH8eTQr4J8Q+m8FCJ1d4AhN2zvVcudz2dEDvly89ZVvuSz
 rKMA0OUC9Z12OsuJuCHAx97PxNgqmIJgzBjkz/N+g/doUPm8IW/4G/ideTfcESEJJuyDA9wvz2a
 4lrncMSIQwYEetEDNAIdeqNMB0eAfWGBuldj7wtS7iMqWq5ITFdvoIsM7YeMhXb+wONthzCfidb
 ZELYckVQSA0+BtZ1OnMO+VPi87CoTyEtF4z0kVUZKCyAr6XNW1Oz3ZzFVrc2csfs93XJWL0JubF
 0bmxEbGpRw78MuQk=
X-Received: by 2002:a5d:64ef:0:b0:4a7:5eea:fd1b with SMTP id
 ffacd0b85a97d-4abb954dafcmr72711140f8f.49.1796143933702; 
 Tue, 01 Dec 2026 08:52:13 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:13 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:23 +0100
Subject: [PATCH 2/6] mmc: omap_hsmmc: Add "ti,dra7-sdhci" compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-2-c4a23003593e@baylibre.com>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
In-Reply-To: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
To: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>, Stefan Roese <sr@denx.de>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=828;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=bjh247VgLfU7S4p0QwHR0SrzVOS73zkZe7QibS0k43k=;
 b=G8jB3rsFx296aS05kzjmN6VtIyHwBjLFSXn67Vwaxt8hKiEhktzN9HxB9rNfd7Ozj1iiN+jsh
 DCp4jQxRjDDDhujQiPBiTjbMWi89QV0QPAaUoUHfouNq5cPIl8ykgXl
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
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

From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>

The upstream devicetree uses "ti,dra7-sdhci" for the mmc controllers.
Add it to the driver with the same data as dra7-hsmmc.

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/mmc/omap_hsmmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/omap_hsmmc.c b/drivers/mmc/omap_hsmmc.c
index d0def3c0724e..3c066ab30feb 100644
--- a/drivers/mmc/omap_hsmmc.c
+++ b/drivers/mmc/omap_hsmmc.c
@@ -2024,6 +2024,7 @@ static const struct udevice_id omap_hsmmc_ids[] = {
 	{ .compatible = "ti,am335-sdhci" },
 	{ .compatible = "ti,am437-sdhci" },
 	{ .compatible = "ti,dra7-hsmmc", .data = (ulong)&dra7_mmc_of_data },
+	{ .compatible = "ti,dra7-sdhci", .data = (ulong)&dra7_mmc_of_data },
 	{ }
 };
 #endif

-- 
2.43.0

