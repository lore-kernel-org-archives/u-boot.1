Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA47606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DBZfZwu8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cDA9Iujs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02BAA405F9;
	Tue, 29 Dec 2026 21:27:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lpwv-guSVeCb; Tue, 29 Dec 2026 21:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8CE44062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579620;
	b=JB6R3hOsOiUVr7baX3wzQK0PbUU0spPZblYMWwns9a7t3pywnx/Y7QZ/03Sr3egcg5+m
	 WUYmAt+e2PTYCX/i9tsYVtrR38fAQR7PpKLlmozcRpHKVqtEw2tp+OYbS+dZbSBLUK1FW
	 tREUf2LWhKgqaVswhLKzPfztTkseQQTPOYiBmcsNBCbEnIO3DPctIigRUIIGVjpvLZZgl
	 smpIcbj/Xvr336BKDfF0N1gPEz1AENMXMsrZ4M5eGdmA0dr/ScJtkfe2XhX6+rHEu9ZLn
	 fMnftE/sl6rLp+VRHbvFyfcv2/YXgV48CK0lNl9wwIQmvx3qdzRBKY5fo1fVt/0JsgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5N0l/a6kj+850XaALjWzFGhxAeZGNrvmsU7QNcMNuJ0=;
	b=HiXam2MQ7r2flX2t/HphY2OZ4H4dP3sSqP0cnutnk1QGs2/NArxT0LGa8MHttOkKhcZB
	 RA/sEKTo8t8eTM26h0f3VoYA01mk52M9gAyl5hnaMtd6z1LU8MgM5/Vvhd2dYwsLozCpP
	 1ks7ex4fgYgEt5cypXuAqgZ8Ubu5q7LY7sll3N9q8qLlp30P5ng6KI50z7Bja4FuKlODs
	 HgorTl02Mw96NEGWIxB9H2LKsiVynq8CcbnS59cmMtLbLt5Jv+ii4PLHJpaJeUJI1ORHy
	 vqJ7DWlHbPB5vZH4iEEB5Yn+RJTRYXAXot4AlmQzD6nkuw/tH7voEWb9KMLEHBWmN/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579620;
	bh=5N0l/a6kj+850XaALjWzFGhxAeZGNrvmsU7QNcMNuJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DBZfZwu8LXnBK21Dg8F/4JDwwZQbLE4elAWqNN9gxTaf3XocSvunyVPwCBp9ev2gC
	 rNXku98r22DqWiIx6seONes1drOcK+eA3k+ACc4hlqD95uNiFBZv5+CWiZpfTte64q
	 dvwm5GUs3b0tZrCUD6vcz0S2bqhu/JQp0BNF/0YJEk7aqNz9s5+vGSUWZceR7f8NOC
	 1YHbbwSrJBL+0bBlaOqeb4fqlQb6ezwd36GL85HOLennoqF6Rn3/+dV3qdh9+Fie+6
	 fBc35munCAl25/RcpLMg8FP/zEovcPgPHGzDvmvQtQQ8IM/N2LRU3Uj7sI2IR7FA2o
	 6F22fT4+vf+CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8CE44062C;
	Tue, 29 Dec 2026 21:26:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AC79A91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 92D1A401D4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5BulsguJsUvo for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8F34340127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=cDA9Iujs
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F34340127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so5644856f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579598; x=1799184398;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5N0l/a6kj+850XaALjWzFGhxAeZGNrvmsU7QNcMNuJ0=;
 b=cDA9IujsEwsSIJEbM0Umq7rmksZAFcqWWm+UskJK+r8jiuOGg/Ba+R3mfjdxKoNYdt
 Qg24LwooeOwJUhQbSdo49R8JtOgjNiHhuZmBU2YF8iz3n65RzwYMd2j7tpPCdTs4n9k1
 Sjeb7B4L/+zNETjqYl1lyPCQgG3R6/4jynyjINGc6EEa2bjEAH5v0JbY6d+UWDrFVN48
 0ySZkkk8VrqfiGSgtxmZHsfybo8P+fBlrrUzhH/y6K08OcPq1Vny2c64IZYRF7T7UPvi
 D6lP31TNlm+1GBFuz1Ec+XnxdktoS288UkC3UeK/9L1Yir0yohmdILoithhEjyLo7zYV
 jv5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579598; x=1799184398;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5N0l/a6kj+850XaALjWzFGhxAeZGNrvmsU7QNcMNuJ0=;
 b=NJBI17LiCuIkzUU93x578J0m3ZEoQNe94MQUaFUPSEVwfxY7ENL0131kNWfH7vVvvi
 W+1qnkijR/RXddtVwZNgIw0dqlKx/3m5TqXBTaXmaV2hC0LbLKA6GReTX23nqmeULV65
 seydUjSYC438e9I5MecZ9yglaaYWBsjRBkPjLzJI59hJ81zWW8SsH+2OZKq2RwKEEkIg
 4autvFqOgswSnTFKPds+nRGV/OE7FgY4X9ab7TDwr+jOA0I2C+grZ9d8GJj9EoFcoAUY
 5UzSL95X9sb06HHpT7FCzdKPiqLUHvyrZNoormkaJAcr5luK/Rtt76498lJ1+Z6hkwqr
 J77Q==
X-Gm-Message-State: AB4q+uG2rJNe1/XL+IfFMceC/aptpQxbtLTIxfbigu3JfWUbm1pyHtY7
 Kqi9P6JiSrH535ChEC2o6DdGVb8/zHVpazFTdwtzN84nXsdz91g30bk923E02Gae36Q=
X-Gm-Gg: AZFdTZdfCPe5hHrdxSysVG/U7AL2zhHN0I7Gb2I2MbMzWr5LvaI0M5do5/SA2iIQsTM
 tQnz/IAbbnAjMkCmbKD14k7LDPbJ+HYtNHmlxMWxpI3EoMw9us/DoxCUy1G5fw5GeoqYzm4BYHi
 V6XjNxc7Q/SVrZntsJObg78UNl5ytM8hjFpf4Uv9YhFGEj2Vo244UkrYEXykH0ns7EmYBz5ilvV
 ncwnZFmty6CJCqPj6pRHzgsZ3YBWKnCcDoF0J09UzHa6INIlpI/Lih4UGNl9ST6G1dG9dJOLd8q
 61SlCfGXABFpD9Cy3KwMqN1V77rxS4WRMxJy+0Dq1m67+bt7NvqLlgmYnacsRkeYpRKgCPz3r/r
 cr3wQXgpVPB909snNCJsPfICPLYY1G0/Shkkxr1tcA+P8HIiz04+1cXknym7WmzIZFl+EIP8Y6q
 PQSI6+BV5X0nIzK/NMW60b3C+YEgeN5CoNgvOJ2+cOCIYiLRqc3a46IcqWBdBWdN7QtOP3aEiKV
 pmOvo6Up6h2xnh0e9LLz6qg2XDPvtIznpnoc6ZRSeRKTJxZbxkO5EKJ0gzATXixvKaEl1RHLhr7
 XT6Q9Ut1xOYDUXN1I6Re+XeXjH3Bmy+ZIFTusEvicdJGrdOi5gTWh2UP2nDMd9T4TOry54oQMDz
 EQYCL7HWCaxOEzPpjb5ork+hJ9DdOmNMx9XiM0Ko=
X-Received: by 2002:a05:6000:144e:b0:4ef:4e21:5ce with SMTP id
 ffacd0b85a97d-4effb74e0b1mr32225678f8f.0.1798579598366; 
 Tue, 29 Dec 2026 13:26:38 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm60610138f8f.25.2026.12.29.13.26.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:38 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:35 +0100
Subject: [PATCH v5 13/14] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-13-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Reviewed-by: Tom Rini <trini@konsulko.com>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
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

