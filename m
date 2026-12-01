Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E09F606A322
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WsBUBGAu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A5hHEGqe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2E2A60AD8;
	Tue,  1 Dec 2026 16:52:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8LmvF_9Hb8y; Tue,  1 Dec 2026 16:52:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC86460DBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143942;
	b=JGJLb89eMe4SQo7iHs/mlk9Ig/NT/8g7kXzyKhDerHLC0FLyhpJuc2dB6vn0eugCscty
	 BF4MY4++/xBmvuaUTH/u0Pfj1Nt8KM3vnECdtY8Sk2vyVb03Qh5RPoJtXtjWKDtu+oiU1
	 XE0HzyVvKnahY3s2efPYQOGTlvA5QkXJq+TH1Wmz7Un/KpU3wjNNpnyFpacK6BsScL2Mg
	 pX0hAs36hc20ovTcsxNkuM3+wHY9F3or4Lrb6IbVVlMlCMBFuqQSciDx7BqtFSZdI+AO4
	 089oakpLflOAE9INk2Z9yRFVZMX5gaQvP3WrGgCQPRfh2kIDIaPCV0HTarTzJX/6ZOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143942;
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
	bh=QlP45lgLBPnjrXAevDe5rF18FW/1bLzrcPOt2B2Q730=;
	b=EYa9fIZ3gcT3LN4OqhyqeY435bAlip2/ntuvXbyeqW1gehGHjKp3N/otfpiXDX7l7Mth
	 tIAMzBEooKmsvOe+E+tlQKxdyjhHGe8tNTldeB3mq1dornuEsWmlOqQtuFSgxoY4rSKY6
	 xvqjd7jKj/g2G2W7QFWcQXf8P43ddbZSl7YILLL7gUh4f5mf+gqn8ArwIz6LzCb+fTQK8
	 3QbPIH3WyK1CUBwxCAOAKvq1AieT6Ey6hmw7CNB5t0fIri8XPfGOwSXtiBuftQHXbzoL0
	 bPuXElKJtiD4lrgc3a77D1+YaNkj8hmDFUdz/B7os4a0wAhkANECY4c9WPCCy/LbvsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143942;
	bh=QlP45lgLBPnjrXAevDe5rF18FW/1bLzrcPOt2B2Q730=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WsBUBGAuryz6Ft8nlKwS5s4SsDAPiweSpIoxgAGAWkFwFmB/U0QeHsaq44lxS7eam
	 QgukniW4mnSJ5RY7yiQ/C4tMd/ZwSjTDaLS5QFxH3d/mAsgpgYPdG0peBE1CWKCYRe
	 hHmm7goJR3K02FPOdtKDrGUxAqK49Lq6KNHl8XdbNPNH4hyytcYc50cMR8RvVuFvvK
	 b93a4dVG04zLhjXSKRD4ETAv5L14WnFkDNDCXvsUOF8auzq88vwCuh5qteelg5U0mt
	 zHthaSbpDeBDDmUAFlBZwqMoo/+uosU+VmbWYRuOvqXidc7C/ivGMBaYJX6OC+2PEj
	 8+4zEYT45ZFZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC86460DBC;
	Tue,  1 Dec 2026 16:52:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8601EA0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C54C810E3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PJ5AH03hlW3P for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C529810DF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=A5hHEGqe
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7C529810DF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-491971ac844so10464771f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143935; x=1796748735;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QlP45lgLBPnjrXAevDe5rF18FW/1bLzrcPOt2B2Q730=;
 b=A5hHEGqesuwe2+imy1tglJRrfWESBwU+pW8h0clQd0PlJ91v/BJfUhxrQ6JwHUJ+jA
 qyaMaLcliYvXGGpGCjzPudZXyKN4pChQ5AwIjjo/sUZ6zWcZpTb/Ak2Pn9ibhqdWPeJK
 /jWnLW1oDUS9b5oc7knbjqC2cs7soWZBIHkPVppzPBNVTJoKH85mWqVvvjumdE7a6fBi
 sknEQ2OzkQ88vLXRXtPt5OoLoAbc6KUub24jaqXusZBaM2HuB5giHE6J8KlkDj/kJ8S4
 0NisrSL8UFHNo+XY8uy6mbOmNmtFIf6ZqJfOeS1t6Dfy4Dq/8T62k5awaw07pDNUMMRF
 VUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143935; x=1796748735;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QlP45lgLBPnjrXAevDe5rF18FW/1bLzrcPOt2B2Q730=;
 b=nYREtSTkzWl52wITjq6cum39sXKctSg+WC3iNi7GYfVnWaRuvkq65wze2imw+l4z+j
 ysJieX9Ihw9svWib7JiMw1lGoe7MtdbBMKPxo7qjrjyNDhGMUDvg7y1ZLVoNVHP/5nCm
 9xmgpbMNVdCtIABgiE0xNq5uXHjt+Y+lfh4EiQCdULXUCtZ9Jrc9jdZAetqleiziqTej
 flPVJGtGeoPasf41D8ca8MVt6YvPnHOdmOwC2+vjvV1tGlm6dFO87BCmpIGSGg5auMC4
 24WwA4CAbFVKlLdk9kVTmbArqTkFpKhAvoVp9Yzinx/SjsImUCoH1IDXxrJvH5rxlqCu
 w84w==
X-Forwarded-Encrypted: i=1;
 AL+hErFJr2YmMJzFUqUt52C24kOsCSs5Ea6YGqdO6i2Q1J7TZNftTXk6sSRY/AvKmXe9foGIDI9ieAg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9v+mrMPvtX5+LztDtIdFS60bKyOXRfGq0XjKTGZLh5zZSLM9sr
 GgBsJh2stAxnto7/ndSf4WQVLI9RF9gIp2mT+Eog2bI94EHLHR4LTQbEGnrfDbrqF4g=
X-Gm-Gg: AZFdTZej+7Dr3abiMPYxMFMf7odpgd4x2grc8V7S2v0sP0zvxTfSClUsZR0Aes8Pp0A
 unuvPu5R27DmF34SM9EzO5u8pUtQJIzyzFvfltOyc6394wsKVkCedF+6Dzn+1mgrt1d8vNf+xHG
 +L48Sxn0hQDPukckUtS+FU9eL1qt1BJNpXlFeMMsdSW1ERY9n97b5/49sbRldi54j6/d1MpKk62
 uJ93NSmS+JjMVB8iOIP/W8vFf7JT69zzg3pG7VXNeynVh22nFCBBQ0gCQe5YZthDPp/Lmalo88O
 MJsp6DW7Vu0DidZwsfUBSshsZ96clSwqZSuFOSo3gND8dm3BEmUYWz9IEQExN2qxDF6OvevOjsw
 lmKhnGV+GIQndgXgYle/DKfSU1rSpmswvhUpWCnIAwe03vF9NGxR6vUebClEciXMDekLbeF6fw2
 +UxGMf477kDLfl1sAvYJGSBmKaj0ks8Nzp+fQXCwfgmgJxO6Q7mp01tb4aQijeEfxLadeBN3DCk
 CNg4wT1RkSiR1pY9AKwNK9T7LlU1SH7qhqfkbaLjW7FMtsa7f9m/i5x5tOZ5wpLOppYfi/mqKGE
 ZQJZIoGhXgPdGQyfKDWPLxAX9S999RHUoHO1aJDhDp9tPsY1+qqJCrQeQXKJ2x/GnaTL7aoGrVT
 22ZSnzzptY2agRFc=
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id
 ffacd0b85a97d-4b628a02b39mr50366398f8f.21.1796143935038; 
 Tue, 01 Dec 2026 08:52:15 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:14 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:24 +0100
Subject: [PATCH 3/6] configs: am57xx: Enable PHANDLE_CHECK_SEQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-3-c4a23003593e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=1640;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=vJ+uoyQsmRKkpn0OAHe7LGLJ6qY/0/RU8/p6kVf5uek=;
 b=9E5rbvxwtE6lmRLNSB3P+t1E/anKB8j5UY8cNHYJFCq/Au2lnGkRUaGHEx2nM+qv/2gwODHI3
 DqrJFbipIIgBxDVJ3VmYkC+5eCNe/mH/1ckey0AjAXNlunkocp0STqx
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>

In upstream am57xx many devices are embedded in ti,sysc nodes and end
up with the same name, e.g. i2c@0. Enable PHANDLE_CHECK_SEQ to avoid
conflicting sequence numbers.

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 configs/am57xx_evm_defconfig        | 1 +
 configs/am57xx_hs_evm_defconfig     | 1 +
 configs/am57xx_hs_evm_usb_defconfig | 1 +
 3 files changed, 3 insertions(+)

diff --git a/configs/am57xx_evm_defconfig b/configs/am57xx_evm_defconfig
index 04dcf63d0bb1..c94563f7605b 100644
--- a/configs/am57xx_evm_defconfig
+++ b/configs/am57xx_evm_defconfig
@@ -116,3 +116,4 @@ CONFIG_USB_GADGET_MANUFACTURER="Texas Instruments"
 CONFIG_USB_GADGET_VENDOR_NUM=0x0451
 CONFIG_USB_GADGET_PRODUCT_NUM=0xd022
 CONFIG_LIBAVB=y
+CONFIG_PHANDLE_CHECK_SEQ=y
diff --git a/configs/am57xx_hs_evm_defconfig b/configs/am57xx_hs_evm_defconfig
index 6b91175d790d..1429391c0f00 100644
--- a/configs/am57xx_hs_evm_defconfig
+++ b/configs/am57xx_hs_evm_defconfig
@@ -111,3 +111,4 @@ CONFIG_USB_GADGET_MANUFACTURER="Texas Instruments"
 CONFIG_USB_GADGET_VENDOR_NUM=0x0451
 CONFIG_USB_GADGET_PRODUCT_NUM=0xd022
 CONFIG_LIBAVB=y
+CONFIG_PHANDLE_CHECK_SEQ=y
diff --git a/configs/am57xx_hs_evm_usb_defconfig b/configs/am57xx_hs_evm_usb_defconfig
index 0be817837533..630b8edc5776 100644
--- a/configs/am57xx_hs_evm_usb_defconfig
+++ b/configs/am57xx_hs_evm_usb_defconfig
@@ -115,3 +115,4 @@ CONFIG_USB_GADGET_VENDOR_NUM=0x0451
 CONFIG_USB_GADGET_PRODUCT_NUM=0xd022
 CONFIG_SPL_DFU=y
 CONFIG_LIBAVB=y
+CONFIG_PHANDLE_CHECK_SEQ=y

-- 
2.43.0

