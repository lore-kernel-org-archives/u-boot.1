Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB81606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 11:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ds0l57F/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoLFacTQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9BD956071B;
	Thu, 31 Dec 2026 11:05:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6LPnrain2JGe; Thu, 31 Dec 2026 11:05:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6A871607F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715119;
	b=UoVv//cyv831axAiSlhz//UcRLIdBuvzEAE14RvH3qBBj+DM9pKrUaq3FY6oa6fP4i4C
	 c79/1Rq89Z2gulPOn6KyOzbszGkeKDzMgNHAjhna0eKRMTJl+4PQWQ7lDqWEn59PPyz4S
	 VJdhtnqNQ7VHePBclFNa09wAa1eT+SRXkZtcCsnELqUCQaoRJvvOw0Tjr4gTG8hmLIUvI
	 Fvvq7WYBN1//vDI0+ibZY2rf5ZmWjcYbG5w799melzy3iZpvY5RL+mkFWxaYSBf/oBLB0
	 664ewGX38gGbkwF67VO/PVPgIavd3+FdHUVJeC1wf2V9+/9vyM1X/NAU80Oz/QkAVHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LUi27TEnT2uc0s0p7BLp+oWGcQUzZhMkZKIAV+76csU=;
	b=rCxlGHJ7zVkdl7aOO8akb3WEN7l+/kKT/c19c1bE/oqmmwjYPJUjBHLSWfvepZ+BYLwG
	 o0zCFMc70XKhVI9ezhQJw12akfBKRJrBtW4A6YaW/v5N1ZNGRXxYjGtl9dhKbSPpAFNG8
	 ++wOoXRsnH0FFu+hEYpj5RkCi5F83ERlQ7kI+Gs5QhXfLs6fHsontaW+WjYQzmrCqWXAE
	 xp/smJ+kQwZcWO8DnaKUFqXv6I6p6fM1nu1M4M2/F3FNNko1GCbqNi5c4xKW75GNd/hIo
	 /ocl5jnQzs/bJwbSxDz303Ns40Dg6Mtdd/GHoZRf0GjLG+io7vUzlA+YL4eKZ9mRwcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798715119;
	bh=LUi27TEnT2uc0s0p7BLp+oWGcQUzZhMkZKIAV+76csU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ds0l57F/MtpjGjiMjSDPjjMFBragsCVgO6Fqnfe0efQjUpRd1k0ekh1xlCnJI9BBH
	 L47t5ESzNZ9mdIDZ58HZuRIDtfF5z3DQdJNr6qKhd04H8ndZep2RfNvd5x/o3dGIXg
	 NtnzOTyjP2V/oyIOPWMjAQG/r+AkYPvfAL4w0hpVpBRLCvVgEZiVTgmY9q7Gw+5oG4
	 tbc6o9ALNuBdmnMc6tVY/Ypx2OoWBsY1GDQOOro/rYS8uVxpI9dT/u6UqxblZ4Gtqc
	 Mcy5p/l7JyLjvz7xxAX4tPmCX68+YJWBe41cWgC92UoJH456X3X9db9qMbcuk77mhS
	 dk34LVq2Kcbig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A871607F2;
	Thu, 31 Dec 2026 11:05:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 39C8D448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B82680A78
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gfe6ds-HnU8M for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5056480B91
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CoLFacTQ
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5056480B91
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so4744752f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798715110; x=1799319910;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LUi27TEnT2uc0s0p7BLp+oWGcQUzZhMkZKIAV+76csU=;
 b=CoLFacTQm4vvDc79TrSFXfQHjGUlukJhE1X/fXG/64eIto19kut/3rvLfBVaGKXxVc
 n3Mvop5cwgc7sTSSZzVpFvj6hPuAtmlE3Sxyt5BA7SMa1SvpiL1NXVRKi/FoAQAbhSXN
 /NB4Yrf1wFdIJdOBWPeVrveIfuCfT59ppdNNs3r1RF43K7xTdpjwGlrFECVN+cVa6e60
 YsMCBeKOqhuSkAGiIOsGwBrKHiSgR5is1h+bSju0FQb8BNYfZAWQMIqWYguraPgvkz1N
 eQhAahdEYbgv0Efy7eJpkPjmDv6HbReBRoUOVuYITJ+txr2AfodicD4VoKwIK8qKs+Ts
 RqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798715110; x=1799319910;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LUi27TEnT2uc0s0p7BLp+oWGcQUzZhMkZKIAV+76csU=;
 b=tXZUU+ddRcZWcQmgM2Sduxt4UtFYBn0na4/mBE3KXl+IUfBLN9s4Y2cl8SzXZLpAws
 NtJ5dno26lsbjWOBpKLGfIvgJRwTloYYJlM+znXgENy3Fz9b8VDQvDYCYTWbR6jliwcB
 Lg+cbSwDvCoflvEGf1YeUAkTHvr2jXv1+AvAKazkH+JsFl0Y26V7t2sblH3BDq9GChWy
 OaEmQtxeiqPesALgug3H4yRBzGs0J2srZaJ2ZChsiA2oQXGrHTFQvkXqxd9AetgfLuSA
 9x9qs1DtK2tiR7rCqjRlLEqWQCcdGQ9lm/V2BdiDXA3QhXsAkedVsQyDK7Niefmwoi2u
 0r/g==
X-Gm-Message-State: AB4q+uFOauRPauPNDZ3gO7u29YQJw4aexR5e0dMP8hKKb6+lql8tXHCO
 EA4mt35P5XwXHwo4SvhlLnB6/RdUmQFWmNIgYRrnklbq1d7tWBCNLopS
X-Gm-Gg: AZFdTZckeCYibrmjBivwrOd+PXwP16i5STxZOaG3wVshjAao+0ROv38Ib9Ydi/dFen5
 EIIw0I8Sguza4G7e8w6OmTKuaccisFd1rYY9OTIrZywezt0BHLUF0h/9yVo385zW2nhZIMorZhv
 BaFJdzxiXR0FAvTTV1UHdMASUjXuTerG4JK66s9T/2yLv1e++G0YfVHZ7vUYqlMWR6fiEu5iP0b
 SnjpJeRILcGA3inPu731h15adAkjY/hC1rTt7+JjITMWxaMFMakyNhOb6/zzvQ/A4XCbGg+bW6J
 cjGR1q/30ZDVio1hEFvOUxIW1DCKBLnNkP3edIDY70tQDQiWOJ3lzj4EOYjmcpKfzLJcJeT7MtM
 4UHrkQtXDDjKJxQgncolOPwEtDAubnkXkqFGN03UlnLe3Ocnk5zI9XeUeqo7GlLHByVTw8E2Bt2
 3zDu1Dw9SOYlX1zmkZ9mmGUPmS/ywgSuV0Sbw+uMcfxu/ufqXEdjtWerpoJd9LNDgMUrEtkW/Zz
 X9KbvaXo4EJawBwE+SjFLQSOSsfJuhx0eVb6jBp0a+RKyUTTJ/mgWNe8iGKuwK2y8wrSfH7WtS4
 YFyRvBCT4sEpo1oJFJYMQeOOf3dIdV+LaEjAyDE2JRRVySjRhVuUlsCRVD4Y
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id
 5b1f17b1804b1-4bdcf8bea84mr489999055e9.8.1798715110106; 
 Thu, 31 Dec 2026 03:05:10 -0800 (PST)
Received: from [127.0.1.1] ([151.71.179.72]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1140929985e9.2.2026.12.31.03.05.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:05:09 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 12:05:06 +0100
Subject: [PATCH 3/3] block: legacy: Make xPL_LEGACY_BLOCK depend on
 !xPL_BLK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261231-blkleg-v1-3-d621136318a0@gmail.com>
References: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
In-Reply-To: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The xPL_BLK and xPL_LEGACY_BLOCK config options provide alternative
implementations that are mutually exclusive therefore it is unnecessary
and misleading to have both in a configuration. Right now, xPL_BLK
prevails in drivers/block/Makefile: the xPL_LEGACY_BLOCK option value
is relevant only if xPL_BLK is not selected. Instead, make
xPL_LEGACY_BLOCK depend on !xPL_BLK to prevent xPL_LEGACY_BLOCK from
being selected when xPL_BLK is.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 drivers/block/Kconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/Kconfig b/drivers/block/Kconfig
index d44cf4bcb6b..8a882ec1563 100644
--- a/drivers/block/Kconfig
+++ b/drivers/block/Kconfig
@@ -9,8 +9,8 @@ config BLK
 	  A filesystem can be placed in each partition.
 
 config SPL_LEGACY_BLOCK
-	bool # "Enable Legacy Block Device"
-	depends on SPL
+	bool # "Enable Legacy Block Device in SPL"
+	depends on SPL && !SPL_BLK
 	default y if SPL_MMC || SPL_USB_STORAGE || SCSI || NVME || IDE
 	default y if SPL_AHCI_PCI
 	help

-- 
2.34.1

