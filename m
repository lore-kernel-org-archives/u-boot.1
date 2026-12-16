Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A877606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z7o+Z8KM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwaKmY1Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CDC8821FC;
	Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GexkIbULbNAs; Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7A54821D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424260;
	b=dx8asYMrxWkGmdoSfeNoZDlpOyJzWxHdNGfUyvzZCkGOd5vG45Isg7jKqoip8IE15bli
	 JqiTQiu4cNfqJUZkPH8kBtA+BvLSyjJwSM92UrckR1lOJo6qt4WUlK6D+uvgNSHMLxYWs
	 rPxMWk0eqqRGe9OD2hyj8MTGDsgBIna13qMOdKf3TwDtuuq39AK+uKZKI9QghmSI35BWj
	 oTlnk8TPZ0zUl6DZ7yoKLmWvatc5tUe9FH4RPyvORIuJgFvDjFgxsVy/cK+FWARoKwtq3
	 yhP8ebAO/VhhnNaEqXGAhD4sTID36idkVGSzGPfXNtuV/mrB+P5bfAlWum4mog/zs+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
	b=gKcGAqmtRdex4R9ViwMV8sETTUVa/Zbvm2BJo7JhyOpR8Z1+RdJD4CYOs/5hP/n5cPG7
	 3Q1TRxdBJbGtHfwsaslXKLQSX8oc1iszZv1veZyAi1S2nUxlm14pgdA80gT/3wFfXZOVP
	 bkLRO0+i/HU+RUgAc3/bOvYiknr0KLVjBuyuyqt6oTsQ+ak9PeVOKHygVrw+50xfrM6r9
	 HvgGMTXbKvX9pSGDOKV81YdaEO/6nJw6giJizPFVKWCg80cierfFTMIj9mV9Ni7jus5UT
	 pLlsCt8j51bpqqfMT3PWFGuhZ6YlM9kOLgIt3bJBVPqBvL5pQUPK90DFdtrosOmlEiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424260;
	bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z7o+Z8KMxqBQdrlePLTzGXKRHLWiUq3kUOlyXfTmqTJK5zmbKGkZHXjRkmDTeOpy3
	 yEKsWC3UmpWsjh5r5Y/Sd8nS2nRaDFR5+zXAYCdU13gbeZESzjleviwhq5eOLfp2X3
	 tMFyAaVRmpuUuy2O34WenEymEMHnmTiX7oI+6lNF9wcTssL0Dc0O/4aONk31KNVvNK
	 Cg7Bxn3rGSW6Y+YhTOXLbnkmdHuiQV1OVvOB9oPGlXH0yXA6Efx1oC6PFO26QoH0sf
	 /4GkK4v9xu/h4NWgObvPKsLgPBkW5IveLCrHA2v6fSTBGBnFgpOqElfMGn5As5WiF7
	 BMgNsZgXFBlYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7A54821D6;
	Wed, 16 Dec 2026 12:30:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D55C372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E62D660E2E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id amyQMNhlGaws for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:30:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2CA9D6088B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=AwaKmY1Q
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2CA9D6088B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:54 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1182903f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424253; x=1798029053;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
 b=AwaKmY1Q+xsEgXjilDQTmLc7D40vva9tQ9TkNS+cY06Tbdm7TE2Thj8LLZ80FygLzd
 /qU67JuXmPRk/TtEMmBMoKpF5CWern8tF8zuHhaphhTAP1lchM54Q7T7DexZmsJNOQuE
 8w+aUoiGRw1GcK75/NNWDA0UNo9Heolvm49GkRlAirUcy820EpWRV87cxyvqzTUwompV
 t+Mt44gkttFvcW9vkagvb9HskOEMeQ1JNGC/cvyGBz2q1au87JNnC4V/c7kiGjZusAju
 Cjp+vuLKgL2vPHcZU+makNbhc4aRjo70bPT0bwBun6Btv/+cQ8q4kjPF43L9/zmC/1ps
 Y0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424253; x=1798029053;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
 b=e/pJinw343RC4BD6yawrDpyFqv++KatWF/64R7+dXZB1Ek9EOvgZCMTN0eo+wph/jg
 dHsms3mFrKcjJQL3bKFPQ7qTabPs5+395TcWBUrmQwVwv51kbKizhhw5aYfhMa+wziPB
 NJ00lj3osEPN0ZC9h7OVnMXkxkGyOudSgUlx/D/rZ9ITxVgBBr/Snh8j8hkrBRWd0wTi
 jwVWqepfrCF9t0kfGlo9q44AOwTq+Ij6GHhp3K1NNK6Aex2eiMdLr3yMlePZ02AQsy+g
 4M1c/mFyslIUKfn2BE6Sn9iWQYPqC72x/m+3ehCmxOz5MWGhBuBuWG9I688ngy8woAf2
 BJNQ==
X-Gm-Message-State: AB4q+uG9VaNyiWwLxNARKXJszr6Y8EuKlZQksrkTJMfLsfEQDe0WCN8M
 UCHTD/LAxISo/UnHy/YD6tQoE/kJ+X8ZDvkNVXQx9kG8RV6SgrWrn4P7OKBbI0zdG94=
X-Gm-Gg: AZFdTZcM58yM5OSpaebSe2szZ6yVBO7buK/DMQxyAWhrxAIQDXQmfFFzbIUONYTVS4R
 sOA3897LMAfOkQSZZSofc0WCT3qm2QXOvT/byvw7WOua7x0UBvEV8FFgdFycRbpafNSdBm/HGGx
 LrH4IsBjZD7R4DaqrOca2hdzMM0nRoEx9Umy7QL16XUS6/zapCDpikPtqBvzm69Rj1YpniltrBh
 ozLIix5HPs4r5zc0u1MoZ/s+NLwxzUxXmIPV9jyOfbx6+OWGBNx9/v6/nEwytXmDa3HPzOTVqBq
 uZkTbW/padDammTmMaGvRejKJkO3ILPl+HmMMyjvthAtB0HxDkJigO9xr0a2frS7RGX3f3jkl30
 gkz3zh1tHDZ6672iGlSaayzRYyYbCIAS5w3IAr/M7gsnAaC6Ww9/OvMh3BbmmYOs/IaeFWl3y78
 Ret5/gMcpjxpKGstLOiRPmrNwa0GuAac2VTKFZQiSorPxKQhaPW/oHPPhb75Cl8Ee5tlm6/a5ZK
 7sydUgArQM2KqIPZuhOxjC1s1LkpPBaikiJNBMU+8sZoCaisz5PvZ6nNWB5wmw33x4feThXywlB
 4Vdp7g5x2pKYOiYBDzghNyRXKok0/p5TnxPHgYo5ds6MLY3LMm/uvhEo/Seg/AFBCByZof2+QrW
 uow==
X-Received: by 2002:a05:600c:8b55:b0:4a3:12fb:1ef1 with SMTP id
 5b1f17b1804b1-4bd92e40602mr49128085e9.29.1797424253000; 
 Wed, 16 Dec 2026 04:30:53 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9281acbasm41137835e9.2.2026.12.16.04.30.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:52 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:38 +0100
Subject: [PATCH v3 01/11] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-1-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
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

CMD_ERASEENV can be enabled with any environment location, but only some
env drivers implement the erase operation. With a driver that does not,
such as the flash, NAND or FAT one, the command is built in and only
prints "not possible".

Add a hidden ENV_SUPPORTS_ERASE option that env drivers select to say
they support the "env erase" command. The drivers that implement erase
select it, and CMD_ERASEENV now depends on it, so at least one of the
enabled locations can erase.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 cmd/Kconfig |  1 +
 env/Kconfig | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index 894fb776eebb..ddb3d4deb53e 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -754,6 +754,7 @@ config CMD_SAVEENV
 config CMD_ERASEENV
 	bool "eraseenv"
 	depends on CMD_SAVEENV
+	depends on ENV_SUPPORTS_ERASE
 	help
 	  Erase environment variables from the compiled-in persistent
 	  storage.
diff --git a/env/Kconfig b/env/Kconfig
index a353ff2ddecb..f3a7a6578d64 100644
--- a/env/Kconfig
+++ b/env/Kconfig
@@ -100,6 +100,12 @@ config ENV_IS_DEFAULT
 		     !ENV_IS_IN_UBI && !ENV_IS_IN_MTD && !ENV_IS_IN_SCSI
 	select ENV_IS_NOWHERE
 
+config ENV_SUPPORTS_ERASE
+	bool
+	help
+	  Selected by the environment drivers that implement the erase
+	  operation used by the "env erase" command.
+
 config ENV_IS_NOWHERE
 	bool "Environment is not stored"
 	help
@@ -143,6 +149,7 @@ config ENV_IS_IN_FAT
 config ENV_IS_IN_EXT4
 	bool "Environment is in a EXT4 filesystem"
 	depends on !CHAIN_OF_TRUST
+	select ENV_SUPPORTS_ERASE
 	select FS_EXT4
 	select EXT4_WRITE
 	help
@@ -229,6 +236,7 @@ config ENV_IS_IN_MMC
 	bool "Environment in an MMC device"
 	depends on !CHAIN_OF_TRUST
 	depends on MMC
+	select ENV_SUPPORTS_ERASE
 	default y if ARCH_EXYNOS4
 	default y if MX6SX || MX7D
 	default y if TEGRA30 || TEGRA124
@@ -312,6 +320,7 @@ config ENV_IS_IN_NAND
 config ENV_IS_IN_SCSI
 	bool "Environment in an SCSI device"
 	depends on SCSI
+	select ENV_SUPPORTS_ERASE
 	help
 	  Define this if you have an SCSI device which you want to use for the
 	  environment.
@@ -392,6 +401,7 @@ config ENV_IS_IN_REMOTE
 config ENV_IS_IN_SPI_FLASH
 	bool "Environment is in SPI flash"
 	depends on !CHAIN_OF_TRUST && (SPI_FLASH || DM_SPI_FLASH)
+	select ENV_SUPPORTS_ERASE
 	default y if ARMADA_XP
 	default y if INTEL_BAYTRAIL
 	default y if INTEL_BRASWELL
@@ -426,6 +436,7 @@ config ENV_IS_IN_SPI_FLASH
 config ENV_IS_IN_MTD
 	bool "Environment is in MTD flash"
 	depends on !CHAIN_OF_TRUST && MTD
+	select ENV_SUPPORTS_ERASE
 	default y if ARCH_AIROHA
 	help
 	  Define this if you have a MTD Flash memory device which you
@@ -498,6 +509,7 @@ config ENV_IS_IN_UBI
 	depends on !CHAIN_OF_TRUST
 	depends on MTD_UBI
 	depends on CMD_UBI
+	select ENV_SUPPORTS_ERASE
 	help
 	  Define this if you have an UBI volume that you want to use for the
 	  environment.  This has the benefit of wear-leveling the environment

-- 
2.56.1

