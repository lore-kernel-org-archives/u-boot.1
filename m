Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585AC606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ahDst1fB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNAjPbui
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 366C681E69;
	Tue,  1 Dec 2026 19:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dz_OhXB73h4I; Tue,  1 Dec 2026 19:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75E8381DFB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796152710;
	b=bf5EY0ucAvb5W5z7NJd1MTdrv0WwLJeksMacArefH0BuaEkasSjgAsP19ZJ883gDZ6OR
	 fNXGlANE/By9ugkg9E0JJNE4WcaHa369PAFVYDokkmwJtGGF7p3a3ilZKxGaSUJJOnusK
	 z57DvUfx5YqWhn7xStcGrL3f5ecHPUS6JktHd13FU4SKCpcB6/x8YQU6e3rHFu9X1outx
	 12gIuhuAVq6odd9wX7x/OYJLn2/Ai2JFU0bXnyGHUzLjSr3YJW26HQLYdpgo0R6jnXcFy
	 53cbdZTMOkwXdYuME0Z68ly1KQ2we4JuWbCa/K8u1liSQatQjARoAnMppDQ6JM9YrHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=84VwMgONFycu6pzVIY7Z5cMGWJELahsbqRMRZvWiL7g=;
	b=dFO9zPHuOcmOUnV7zSxop9wJPZh8u54qZs8/oIo/uteUkQyH9aKQeUx/AsgA/ig12zY+
	 PS6+ueODiC0Mj/0IY0nAwH7WlbBKSzQmkddFcqBBa6DR3TAL8AWkl2JPV0zaTWcYU+CwH
	 a8TKiSkS5DcUFRYm4M2xKpRF1T1lKgNIAzukTVOEsh50HmgOrj+lFf5F5mEG+xyrLdERG
	 AVrxGkSCWFpmXERHVdkwH07HF7pHbq4TaM6RRuA/SUWXcCq8hAeQ4wr6L6kYGyCN9qzMQ
	 hkLOYkBjC8TyQu3DqdWOlVtFQwV0PHsCKCSiTVV2M+3obRRhU0AtzzDb3FquyTLGMzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNAjPbui;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796152710;
	bh=84VwMgONFycu6pzVIY7Z5cMGWJELahsbqRMRZvWiL7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ahDst1fBewn2RRElB6bM1Pnp3ad2rzOVI5HFwd5+KMgQxEehrzfcGwQ5AttPskUZw
	 R2r0hvj94JJ6X7U+4GXajhud9eOBDBVuPCB08n6B0RmydlPSFkBX3y7btaHXbeqS1S
	 JQI+y/keC96gml4M6yuWFOZuul5y5/rtfwNh0OI3XEtEgtc+RnSp2vqqFrrhxq0+3Y
	 vUIcjjBg+KxZTkbqsHOkG9vTMXeYxw9UYSNjmuCHWwvM2a4Z+xal9SWHphWRs4Qof/
	 VM+9AlrKZxPxvw+sp5f98GUR7KlESG6sI3M9OpWLhAxYLmqvpivWqPFy5mGRbZj4WF
	 4FTv3IdRVJMJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75E8381DFB;
	Tue,  1 Dec 2026 19:18:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4B2B49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A600080C97
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKydYSx08j8M for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3CCA80E23
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aNAjPbui
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C3CCA80E23
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:25 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so72107725e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152704; x=1796757504;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=84VwMgONFycu6pzVIY7Z5cMGWJELahsbqRMRZvWiL7g=;
 b=aNAjPbuiNnxx+1F8iAygQdOo4AgkJZ6SUDQkBzZoBeZxOc7yl8rNL2QCnSm0lZ7cSZ
 KYDrVzGIwgDlw3ZKoxdWeqhhp3NZR8jkhVPsEq3ieOdkPQPH45QmmV1u7OuZxlv4YrmL
 qwUFC2d/Xh3oPLui8FM6Al5piDhazLapg2FANqSCCPjGEfbXUAdKZ43QqNeFALoG7JV6
 g3rlmRuMy/IXZ9bDJ5YHvikDHJLSAUhEYz/N2yk/PfGHhpWsJMORifWEDqLEj+gzT9QP
 daVueUapWv0XngeylpVAd86alnd3wXywkRTJuFIJEX/A5wjjzZHn2UNW0hioUdPXV/gD
 0iSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152704; x=1796757504;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=84VwMgONFycu6pzVIY7Z5cMGWJELahsbqRMRZvWiL7g=;
 b=nb3x9nXjwxdwiNbFzR+MA20tF7V6RbnxewoG2HaxrQlUgF+af+ER6vexCsLYofb8MO
 o8X9yaVvaycjsZ/6vXQb1GymoadCPiD4xkrctyt32McOGlNfocku1xZ0jfY4veqnUY5Q
 bv10/pIqEtE8AVk5BJ81VFfUcgTpELYrClbBhlekBIaTyOAYoYI7Wmt5vjq64MyuR0YN
 1f7x4WAlByemyb6NoLQfOuDk9jNPmB+NceInopxeO2GapCkL0PpLuxdGmyGNVVn1m+L4
 ilBmYwDCVi4kZi1NgOsb0l8Q7SDBeZUO9YcpXaFPSBMKArU7mncU1k89DTONWrPenwUo
 ysWA==
X-Gm-Message-State: APuU4Z92kX12szi0L5DcxyPIk/RI9fTQagZ8iPGmHUek4/bmoSVsBeBJ
 eWjUgr7PfLGeRr4XBI83RB3ZlHEig89RgukpR85i8I+kQV7N1+yXSO5L
X-Gm-Gg: AZFdTZe6VfX6zSg3RIlKYsyXBBmciZghONAuwGLgheJ8nDl84IfqVFBxJjj1P5fFMjX
 0iDxp/fAxw5ZGQ4ShYkRJj5+OBa0QbUfmhRlZ5YVc65HSkMu1nF9XKaaDgGy3vRzfufLWF2wyS5
 HSWKVyKyLeJORRFvHc7wd47E6i9JvWoSMxlxc2J+4oKvTx5lnjeUasiiscjZqeQLn96Zq876lA9
 a1FDplDvd4K6Qhw+bA4muMmvu+rm8esbxFuYPNUdMweknQ7xzlcael5MFqmbIlBJVGJ/OpiFTki
 +C0FGG9yIOJ+RB1ClTXYoHrY33IXDj1KwO7emG/OJRc0P2p0qYxF5549PQ2JycK/CRuIMoFaJFw
 gKXWPhRHu0RvGx7a7woGyyisDqbNY8FimLIDsAXNXlLZ6gMZue8gACcaZgA1Z9vykFc4KS22Zwt
 11uYiG4clA3qpDPnZNrGW+2bmUT1rNbiYa7vSoE48vwDQMosY5Ux9goqJ58u/6bXYNn4vVmUwjQ
 VkR1P4RRv/5YDgg1oq72yY70CrLwr6C3yAsWr3O1BnlZ3jNYwoIfPpZdCgvrsopnxlv7wS8zcnr
 QxzpxmrA4aMcEfqb0KXpW0dpbCRYzBXPkRDKKWJU
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id
 5b1f17b1804b1-4bb88826937mr708251095e9.9.1796152703666; 
 Tue, 01 Dec 2026 11:18:23 -0800 (PST)
Received: from [127.0.1.1] ([151.71.134.126]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1400773815e9.11.2026.12.01.11.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:18:23 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 01 Dec 2026 20:18:19 +0100
Subject: [PATCH 2/7] mach-rockchip: rk3036: SPL_ROCKCHIP_COMMON_BOARD is
 not an option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-brom-v1-2-06f157a269fd@gmail.com>
References: <20261201-brom-v1-0-06f157a269fd@gmail.com>
In-Reply-To: <20261201-brom-v1-0-06f157a269fd@gmail.com>
To: u-boot@lists.u-boot-project.org, Quentin Schulz <u-boot@0leil.net>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RK3036 has its own SPL specific code: it is not possible to build SPL
using the SPL_ROCKCHIP_COMMON_BOARD infrastructure. Moreover, selecting
SPL_ROCKCHIP_COMMON_BOARD causes multiple definition errors to arise at
build time. Make this option unavailable when the Rockchip SoC is RK3036.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 arch/arm/mach-rockchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index a27fd2b9bc0..ca514f67cff 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -630,7 +630,7 @@ config ROCKCHIP_COMMON_BOARD
 
 config SPL_ROCKCHIP_COMMON_BOARD
 	bool "Rockchip SPL common board file"
-	depends on SPL
+	depends on SPL && !ROCKCHIP_RK3036
 	help
 	  Rockchip SoCs have similar boot process, SPL is mainly in charge of
 	  load and boot Trust ATF/U-Boot firmware, and DRAM init if there is

-- 
2.34.1

