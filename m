Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF704606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pV4IHZ2X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJfs3z/h
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C5B240F14;
	Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IC4OZDjH_B1W; Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C90BE40EF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410136;
	b=kAKg9zOXK3Z3QaLFdPgDM6iXTGpqwCMRmfvvmsEKTB7rvor9VjInK8ChU9h0XaToh/8Y
	 VgSyRpEApArIba7QLEFR83MRXzqzbqcOQEvWTjwg7Xv9lYEwfNKPIl/mAD7aO1VVfACXv
	 0DDYjfN/AVE04ZpV6NJedK4eKRx+uzjSqmc+lAIcTNYwMQC4NSZbt4RK6KEU3XEzodffx
	 e61lH5eCcsXuHTg6ke19GRVMfZ4/bnDU6NOBw8K0USoSpJ6UOS5BePvw7kRBPgSwa1Si2
	 VvuebafupL46ZSwsB20C63hfXvAlt8v0n2yxq7NYWLQt6uDYxya+sQ41bS1nCUfeopA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SkfHuyXekC+bSkYai/ZUlzF4/aHNS/z7SzC++NHGHeI=;
	b=Uj+ZevhsGdkEB3tICy2Ibn4RTeplLIPWxD3arRgdsZ5VEsHEkXbUcmmmD95RHWdxQkYd
	 a6mI7+n2dqAXMxtSMAPGI+bvZ9+ERT15Wa4DJOcwe4JsZFIRvgpLJgJvaC8OHVjEtKQJJ
	 CW5Ao85QBi6AVD0buBITMkEQGX6GmrrgqsZTKIZkct2Gnh1nHbVmXDwbg4CK7Ozqa9iEw
	 O0rAZ476Fznsf4sUJenEYJlT6h+Xty2pGROUpsyY7AeHsQmE719gCBi9VnCo6hxy1NqOL
	 dHQ9W0F6W56gaF1+pjxKvs1eWZFbdFjCT1pSMN4lIR/oSu9j8Gr2EgTumJLROfc4cSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hJfs3z/h";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410135;
	bh=SkfHuyXekC+bSkYai/ZUlzF4/aHNS/z7SzC++NHGHeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pV4IHZ2XfLqiYAcSi/N29M86dD8ydMAM9cB5z2RSXfavpcOMQPSAvci1c+cXvPKFM
	 uhAjkaoM/+QfKFsLjL1VadoAyK69LC4+/EBNMgCj6o7ZN1i2SLaQuynDdyl4i8y9A+
	 Sj0g39b/CoOI1P03uhsP/Ysu3K+b3aRSPOJcWFON6cUnw1ebnEobwc2cmKXXenLU3Q
	 g3fWUXHNPfipZdPiCZGsbglI6cbL8dJk4mKRd4yEwWjgGqi9trxCt541kpDYiEXOR4
	 C6JmCGVJetFV77LirPBFBiNj2AIpv6320oz6v2ofD+RglqLTdrKIE/f8mbEl43jQDt
	 rtf44Lu+ai78A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C90BE40EF1;
	Wed, 16 Dec 2026 08:35:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F1EB105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 90F4040F1E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RN57JDn30KsP for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A891840EEC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hJfs3z/h
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A891840EEC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:30 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1202179f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410128; x=1798014928;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SkfHuyXekC+bSkYai/ZUlzF4/aHNS/z7SzC++NHGHeI=;
 b=hJfs3z/hMoRmcDIuHwJZEMSxq3xFHMD7K9XNX5TqKaZjuH1ocnO7k5xZkPtzN5ay8I
 kcYdLiO4gzwh5H+cPq6ec/TeN+oLPJfo5kqUiV0zV0MgMfe/NBtlX3szu7dN3xaz7uS1
 rDlstUD1eEEFJpCGModZ8EGFa1J3KmzLZ587EZb0+DEbXn8lgEE9ayxXuiWCNJ+HHPlZ
 A98IaKYABcOo9KCh3tGJ+xuUx5Par+FUmnK1VR2pU0eq/EV5iLRoQWnGKW7rnoN/PaK8
 YIdLrixk3ZgPyGaahCX7PBCoGmz4mtmMoD0T7708H4dDej/tWvWA3d4O5nRaN2MVOTy1
 fmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410128; x=1798014928;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SkfHuyXekC+bSkYai/ZUlzF4/aHNS/z7SzC++NHGHeI=;
 b=xpYIYXZ0Ry/q8Rpdfr6KavV/GXbi5b6GaKnm4RkNAqX509KJSru7oas/c9fuo22xoD
 fx30dY8qtPL6Zi17r3+AzotvkH5ymbEpkkHgdD2X9GieOYQP4rAEjRSsPs+gEy4z9fVE
 AJqXsjAT7vhbhLsaUOt7RQDZwJVQzd1AqjbceO2VxztqIVstQ2LIkeXe/Q187Y00HYv6
 IKBKrgjG5p9+8eCmjkgnHcchCx0D4Wanufo3eYLYIl2EKlPDJNc+yKkru1ovF4ViAY3w
 c2Kq+v1XSmieMQ5xYJVwfZx5GN/VWxlXsdQto9LDsDNqNQliBIOzo6mGgADfDeYaEqJr
 w8dQ==
X-Gm-Message-State: AB4q+uHG8LqObwV7HSnRGgCW6M/ZDyudN16QdJ0TlPmtr0EgeG/bbykc
 ykUdEVmHoWAsSJq6RxmUwymsmtvrOwb7a7sqSpvQ2hVrK4OknQunS5/YdJLuA3aH58U=
X-Gm-Gg: AZFdTZcU08IVDe32y4bPpla4/fXnmSLzEeSniEr10D5jgEck1AazeCvJHCah63fRo47
 kQnnF8355VfjHyP6PxakVDEVf2lckRF7rtZJOUzWcl2I9MxF6bKvfqP2e2pch7d9mX4t3JEBUgC
 nZ5jxq/cALQRRlqYeBpOiH4sfRay1w/uCeU4Hb6mHx5oZfI5ACnqS2J+cAXglhmOC6D0DzZD6Cl
 +sDO370PPI1OCmKf5+a7xyLkfQlNW7aU9vb8O8yK52epUHIW4RYctfrSX6l9uOUCTrlphbmvG7d
 69xVeXhqRtWsll4NVyOimdxz1+xYI0Si5VVvc0X6aR7XHWr9zZ/VbVPkIXmQMVBvoI6vNAmZU2v
 nijbqmKjSE40H6Txj5/t4G/3dgXy1+08t8ImOSHcXP3EcLovy94JnekW86SzlePyWlq21FsG325
 xJmqBYI5rvKcuR11Wk4fY2oyBoAcixk1BHK+sJxwx1+3QFZWhOD4UOTe574ur3EqZPe6SUfmD9d
 paKr9a+NIQkkJWhqhi9XQKatwYV7G6KBqfKalBqsUUt/ar/QtKai6/iO5XNPoBTKspgDWXu5zw2
 KLCIVoXrCNzVmn9erinUvD+toDWAYYaYbg4OgZ7ojiiSDNq63msNcmGSpKy/9UfxysGcUAH8OIw
 HaGmYymUFdvblDsB4ENNssJbkqMXYWZOnYm5+LqiwshHgJvon50qoWJqRJskFAupgN4iPysI=
X-Received: by 2002:a05:6000:4512:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4ea5c41dce3mr2167218f8f.36.1797410128365; 
 Wed, 16 Dec 2026 00:35:28 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:28 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 07/13] powerpc: mpc85xx: Allow LTO
Date: Wed, 16 Dec 2026 10:35:02 +0200
Message-ID: <20261216083508.51959-8-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select ARCH_SUPPORTS_LTO from MPC85xx, so that boards can set
CONFIG_LTO=y, and name mpc85xx next to ARM in doc/build/gcc.rst. This
does not turn LTO on for any board by itself.

Only mpc85xx is covered: it is the PowerPC family whose linker scripts
discard the LTO keep-syms sections, and the one that was built and
booted with LTO.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Tom Rini <trini@konsulko.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Marek Behún <kabel@kernel.org>
Cc: Priyanka Jain <priyanka.jain@nxp.com>
---
(no changes since v1)
---
 arch/powerpc/Kconfig | 1 +
 doc/build/gcc.rst    | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index b4883e00458..20716135cd5 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -17,6 +17,7 @@ config MPC83xx
 
 config MPC85xx
 	bool "MPC85xx"
+	select ARCH_SUPPORTS_LTO
 	select CREATE_ARCH_SYMLINK
 	select SYS_FSL_DDR
 	select SYS_FSL_DDR_BE
diff --git a/doc/build/gcc.rst b/doc/build/gcc.rst
index 16afe292899..5e81b2e6661 100644
--- a/doc/build/gcc.rst
+++ b/doc/build/gcc.rst
@@ -196,9 +196,9 @@ Link-time optimisation (LTO)
 U-Boot supports link-time optimisation which can reduce the size of the final
 U-Boot binaries, particularly with SPL.
 
-At present this can be enabled by ARM boards by adding `CONFIG_LTO=y` into the
-defconfig file. Other architectures are not supported. LTO is enabled by default
-for sandbox.
+At present this can be enabled by ARM boards and by PowerPC mpc85xx boards by
+adding `CONFIG_LTO=y` into the defconfig file. Other architectures are not
+supported. LTO is enabled by default for sandbox.
 
 This does incur a link-time penalty of several seconds. For faster incremental
 builds during development, you can disable it by setting `NO_LTO` to `1`.
-- 
2.54.0 (Apple Git-157)

