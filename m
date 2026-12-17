Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7534D606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HD+S9QZV;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TYv0N6F+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CEAF8227A;
	Thu, 17 Dec 2026 13:33:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDXfsI6kwPni; Thu, 17 Dec 2026 13:33:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9960082270
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514386;
	b=bscGyTviqspszYGJXa5mRkW+AmGaUIJGRFaD5E8MbWSwumot9VZq89q9E06GdpT6CIz8
	 dxXVEkYCLfm++QL3QdK8G/tIWGi4OJ8Wb6V5X1skEh8uzXIULju3PGUNab9NtcOHaGNZa
	 YRoyE7LLwHKWPpU7dJ0NGwsmRNCEC/1LsOCGm5CYkm3bepXeTQi6ZhP/AESFMnmyTSKWn
	 keIOMV/FGbiQFtXiv7OZ7NyCMIm+kwrBKStl3UXhw7uyRKE17aQzcpoAMMLNuhfrR9yRV
	 M0bQZxJtQU7/1Y+VU3MQcDjJZFYe61PfQ3SVJukDAKL2p/v2Je/l+jMI0KemIkqSr3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WUxMqn4Jbl9a5B/0tr6cUYX9F3LEBVkynwk5lgqTzFk=;
	b=QbyZwZ+ibpq7SnDDAN/0ylGWftZgnXbPJQ1MNVWaaSMFl222A3y/tW0V/v0MLhNWLEWS
	 kA8AHY+WzJQ86YE+MEt7IuSkLVfinmAVs21qUfTyF9BL9vX3Ep53KgnebSy1+00FEdVAE
	 z7hAskb+0yKGPxjMnDhIKvAof8YsJp8SZzOchESKwPq5uHq8PC0gFANC1ldKcwj3HPBH1
	 dXGcfG+0fJUTU/hA9UtCt7U4+Azqjrjz+l5g4ti2hOCpNzAux3CWUAdLy0kjGAkV8GE2t
	 XPCbn6L4hFdYD4LyyPdAaMuh+753ORhzCPveQ/Dox1sG6rpuN5mLn+UuIMUaaHNF8tA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514386;
	bh=WUxMqn4Jbl9a5B/0tr6cUYX9F3LEBVkynwk5lgqTzFk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HD+S9QZVn6ZPTHIkHVj4CFM0EHkZlLjkqzXHzpG9YNIECcKhvMlVCYe8gklkFzZxH
	 oJK2Lp5dEkOKg8ZBc4LrNdRAaS0JnKcozxncWu6csnHkb3H4JqWZRKN7NKT+2n1xYD
	 brC/ILgIZ4l4pjdNQz4JgSDKi3IOW4vIHUaHRqAlp/J4CIa4wDhVxZ92OJ44OHDSBG
	 cVMvGY80jQfAy/wxagPehpc7VlXnYykJE/5kBu2pcl0TWDLDjZc47UYJpOQq6x2fBn
	 7iCFOxc+FlB+IyJed1rRELOAPjBVeVpiybVlB1olH6bMeuuBxL8B/f60pd+7H2xSNX
	 LGTHGH7sTB2qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9960082270;
	Thu, 17 Dec 2026 13:33:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91A5D364
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 83A9060601
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P-rIBODsmFwF for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:48:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A86456066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=antonin.godard@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=TYv0N6F+
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A86456066C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 20A094E41A01;
 Thu, 17 Dec 2026 09:48:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E28D2604ED;
 Thu, 17 Dec 2026 09:48:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C0A19103C1F44; Thu, 17 Dec 2026 10:48:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797500909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=WUxMqn4Jbl9a5B/0tr6cUYX9F3LEBVkynwk5lgqTzFk=;
 b=TYv0N6F+WOJa8XFVEtavJ3ui/VnsWSx1f7tglTk3Yg02QquPtni7d6WJPJVVoZYcwHibLU
 p9WWEu+G/zVR8tX5y6/eG9U7cQ5ezadDOdccTf7/1b8o7FQXrp/9D7774f5USh0VkTJp6u
 hoEzCVLBZe9AHfbmYjw/wtBWIcMO2jUZEQxDIfrZk9/k2zHTcMJ+dFAG+q1WpAfqNK3ePg
 0L/uBmiQh53uJKfelS3xTBr1gtsHebvKsLO4WhVSLZCs0mEbwHbfHEstbPB7lwdmWIZKk4
 4Y91G3P29m9y8nzXfw9YMxQ7yRM4BTUXuvHOfHAa8SvyI+C1wSyvQdgNIGj8fQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 10:48:13 +0100
Subject: [PATCH 1/2] arm: mach-k3: am62px: copy bootindex to OCRAM for main
 domain SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bootmode-am62p-v1-1-8e128857f49f@bootlin.com>
References: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
In-Reply-To: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
To: Etienne Carriere <etienne.carriere@st.com>, 
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=7CTOzchUnF8TMH7y9EiM7xGv9DR52Uzho+Vwu8D0bS0=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/gDyoLjKTPkTyua0i9afkXvH+NBNEXtkoxa
 PXOnR2IIKOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4AAKCRDRgEFAKaOo
 NjrmEAC8tdK5Fiis4wfARQrigboZe1Vh06Rn8RJiK3X4q96SfG3e5ufFQFBuSsjfte+Tj/wmrlH
 0GE+Zx2Lcja0EPROK25zPnbVk1pnsQKzuWGUpO3gpsQa5x4F1mxSmd3eHDsTyobP73LogX6h/8Y
 jRlHi+wy1stU2jD/A8blUwBVEoOSNtz978OKQzREd9hnduc52sESzDAhe82KEGmoxRqvi40Qj4I
 JRDMF+wmiR49QLkkLGvPm2Old8qdjQhYaJOBPB5DMcMEGJi8kBlDvCKgeFxRHAfRUcOmY36LABt
 jS9Ei3FM1LN/oFCRG0uzEKbPeb0SSF4+ZOMqr3kWMQZw6LYm1X1bo979PxUV4qpvJ/vFN+TQ3Ws
 Ym02/sItBlkqycddOMaiSZMqa4vSgZT7XztvmIdJSB77GDUD8StQhQWjdxuzD+hNAZQgMw2Gstj
 EG5WPRixp1QcbYkSG517MMYif5nv7Q4p0ZIc5Vo1ik30gEHalLghpawbWCr+RdGWPPT8TL+01Zm
 Y/UgKJeEEJKMWo6LeAF+oEGfSdg9u4bh0pGWYzBrKBNTzdB2we1pfUWEA+U6Aut2Ce1LSgdtuAX
 TDpqhbYCB4NL43+iZgrnu+Etb3RBNP3ve86WPbxxU0ijy06uRzwQByB3zLuZd0ZiytSGKjhDpE4
 LddkUXN2PJkj7BA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Similarly to the AM62 and AM62A SoCs, relocate boot information to OCRAM
so the next bootloader stages can access primary/backup boot mode
information.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 arch/arm/mach-k3/am62px/am62p5_init.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm/mach-k3/am62px/am62p5_init.c b/arch/arm/mach-k3/am62px/am62p5_init.c
index e78b62657bb..9c154a192b4 100644
--- a/arch/arm/mach-k3/am62px/am62p5_init.c
+++ b/arch/arm/mach-k3/am62px/am62p5_init.c
@@ -188,6 +188,14 @@ void board_init_f(ulong dummy)
 				   ARRAY_SIZE(cbass_main_fwls));
 	}
 
+	/*
+	 * Relocate boot information to OCRAM (after TIFS has opened this
+	 * region for us) so the next bootloader stages can keep access to
+	 * primary vs backup bootmodes.
+	 */
+	if (IS_ENABLED(CONFIG_CPU_V7R))
+		writel(bootindex, K3_BOOT_PARAM_TABLE_INDEX_OCRAM);
+
 	/*
 	 * Force probe of clk_k3 driver here to ensure basic default clock
 	 * configuration is always done.

-- 
2.56.0

