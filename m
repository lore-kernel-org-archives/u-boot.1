Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E46606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XY3Niv86;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmB87EdU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0F22820D2;
	Wed, 16 Dec 2026 08:35:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1c5QTOEqO-yO; Wed, 16 Dec 2026 08:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E11B280D2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410139;
	b=ZdlBsNW29VbTE0yfByWv9FrJJYT53Fee5896QB9LaB08IVsQOtLYKM1F3OOpo76JdswS
	 ZiZH3/7aa0YLBu3c0svnUtRvJAtlNTkMoCot+AjR0z83olNEROpIjDg1btpPKyKE9oKNo
	 fzEuOPaWUzMEvI88wBKUI+b4jVz7qTb7Ob4Uj+gDxL0sudEhsoKHGhN80zVetL6eio/QJ
	 LQUm4lZ4opx9juyqS4lUkRJqHAcl0f95BIrop/T0bddm+QNy28SqTY8w7qcXXg33dLkL5
	 Ri98Zre7hR7SAOEjq8ksuFv4h2awJ97rZ+MRRoi5aOOyGOq4wT6tSgtep7LXdIYDUYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5enG/fxqRbvtlsj9ndCge8MRhoJ36JgKDsrxzYw4AgM=;
	b=XPd5zB8VmlCvLBPX0enfhQ7bRhZJEShAtmDkcJN/CZh/rDZRJiiAuZk9fYzmI55m+YBq
	 MaEx2SrE5029Duk78i+MbtSOP+9s1Jh3CBkHTLJapD4YgycPzlNI/k9scDWL314+Qh4sS
	 mdS+Pw1+ME470LlerynlxaSBhOWOIzeV0Hnl5/yyRvhvgUScuVJcZxvvNj0AwZaRLkCrh
	 pexcD+RO1YKFcHvxwHhj/jTlCWzj+o7X4fhPdtOCGNCqUiYehzG5LZzfBowP292NqML75
	 jOs3ncXbBcmT3YZ2XScA3LYKOpj4QX/76zwLkOSJZtlVpafCYq1tq/EBiwIMGM/ErVA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410139;
	bh=5enG/fxqRbvtlsj9ndCge8MRhoJ36JgKDsrxzYw4AgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XY3Niv863vWG1F7b8mLhGch3ZYtMNCY2PL2cE9p9iT6OelmbGgysVbVR4NKLJ3Y51
	 0IIoDx+7h8UIONRFw4NdoY69wiTI5Y3LTelTNSsS38jR+hl16x5fRgEs9VxqxqTWxL
	 5YqlKKXCxWfYwQXAjYHQtKDWQoXxkVgHlwwgYERET7kpNwnSlfy4+zjztzT+8NdWLi
	 8q/4XtY7e50f1/Lub1E9BMhA87GWSkqws6kLDC1J+cp6HjMnLqyk9LMGGQtmHldLij
	 Or26JpSjzBdmdFWBcP+V2QlLOPBlVjWyQPpsLQj0HIfxVFMFN7QFWbleelWq9iuBWp
	 QAqeVp6dVQ0Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E11B280D2C;
	Wed, 16 Dec 2026 08:35:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 10D0D4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0275B406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ie_P3e9wULzO for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 087D74009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hmB87EdU
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 087D74009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:34 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1302020f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410133; x=1798014933;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5enG/fxqRbvtlsj9ndCge8MRhoJ36JgKDsrxzYw4AgM=;
 b=hmB87EdUREaiQnz7oloyqHRGrCNYUKeeS4DWQJOxIrLClriS/Jg4+JebpQ0CdPCZMd
 h05puZZsflMF285W7BsZjlVpnX1pTJy8REYOEVFcMjuRiLIzBMyVG1Lo7tsYVPmeToQj
 jAkrvf1nUlux70tEl/wZ4ffapBzCOlc4T/nstrgzdcl3maahnACjWWy1R38NbQSTOih8
 j2tJgsIREbVG+LauvlI6cTL3+pthcMSEvLM84JuRSQrbWu1U4fJHpXGV5oKdpd5DrLa6
 nmPcW5niUm8bmI103sD0ciAB8WOdFIsgttVS4dg8NGj+Krtw13uwTzFLDJbeg+QorPJp
 icYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410133; x=1798014933;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5enG/fxqRbvtlsj9ndCge8MRhoJ36JgKDsrxzYw4AgM=;
 b=fCn/BUDda7RiO+mfWKWAlhkDP4qQ3s8cnmepD5popgc6CQRktIVSMMLfIUVDlnYM8j
 D4XJU67ZPp9lCpgoj9VjfJmbsjQnZbGMO5Yfrbb0l9Tk0znpBp/mITTw0e/yEmJ3HjIZ
 hi0dfgI+ylPsyOoo0/AZtZjp8LYDMj6leEhxNfwf3NpQy15tDwWP+IK4Rz5U/hh5a3eJ
 rLQT4d8Fpf1fxlfAAB/Hoqeq8tNQjslAqd8w55gcp9Oirb4DNrGn3/iDEDXJVje7kJBb
 iHe8O/O5j4LRTDjKXg22n8Tj7f94ZWB/w7ez36kA3VESfexkJRxofBU7a/kWPxNXOUjn
 TAPA==
X-Gm-Message-State: AB4q+uHM7r3o1LWMBGrftAdFCg2/m42A5Go1eS6FSHeW/aXMGJKgJrjQ
 lwWL5ZI0e37GZohbPaUCViz+SD0IzL35rBX5rX7B+vKlSKHvMLSK4hxwEPOW424CI40=
X-Gm-Gg: AZFdTZdPvJZykNEIP1jL7WTuGfMg5Q31AmOM2KjfY18QCaXibeJkCUyqD3O9/RNvnp2
 y7mUDJdBJulmVTcllgUeLa3tfcPBUN3q9gqLXlnDT9mitgictH1ckqV1rTwBmEU8dG3xSrdD0nb
 jazOkXgSRVDOW9zX9qCsjrc2cNd6g90e0dOzqlGkpK9G6xRSIVQ79DzPWVIkqNFPu6WIpgQ7ewc
 li01tQzoENaQuXI4KDN6j9rUUkbLRGH8dfAtXKVcZXl6veJIr53uB22UX6StbIOQAh8UQpNtw2J
 wdsDqdRihNIaEQFugNhPa4Psz5Cs/Nku9/hEJbaVBUtteDlh7CQlYUzZl/vc39O2NgLfq9ECDKN
 MYh7uUEJ5XaNPfkC3l6RWz5D6Fh2ExmDPAur3fHPw+21ZWJYPcF3kS69Lj5mUfoFWlmYS0zWNfy
 UPO40/xAZ7QdZmfFbL+gKNT6gl5sHjfjW989ocURvCe33Q34mdmamjyEjgQrfKSBgnbLjodlp6n
 jPKnzE1QGXkbg6MhQIEhQQmh6YAiAGhigN4sWOP/vtTROqJJzW7frsMf8V1I0EuFWTHL7xeK8zf
 JJDjJU31syzjCw7ajb+dBOvTOEqStktEbslpSYsRp8Su6kZOejd3USnwyTOlWaFKXtHlQ/enGDB
 +bDI9SHWgIcR6GNFPdGNlhfJytcw2S1iPhsdqZQn1D65juuS15c7l70sR4cNyHXlZIGtIc/4=
X-Received: by 2002:a05:6000:2389:b0:4d0:6857:b988 with SMTP id
 ffacd0b85a97d-4ea5cea8ff4mr3391800f8f.52.1797410132786; 
 Wed, 16 Dec 2026 00:35:32 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:32 -0800 (PST)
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
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 09/13] configs: turris_1x: Enable LTO
Date: Wed, 16 Dec 2026 10:35:04 +0200
Message-ID: <20261216083508.51959-10-pepe.schlehofer@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable LTO in both Turris 1.x builds. The NOR build needs the space for
the ubi command next to the BCH code. The SD card build needs it for
the BCH code that the next patch selects: with Debian's GCC 14.2 and
without LTO, its u-boot.bin, device tree included, would grow to
1055339 bytes, more than the 1 MiB (CFG_SYS_MMC_U_BOOT_SIZE) that its
SPL loads from the card. With LTO and the BCH code, it is 992443
bytes.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Marek Mojík <marek.mojik@nic.cz>
---
Changes in v4:
- the SD card build without LTO fits into 1 MiB on next now, so give
  its size with the BCH code of the next patch

Changes in v3:
- sizes measured again on next

Changes in v2:
- give the size of the SD card build, which is too large already
  without the BCH code

The build does not catch an SD card image that is too large: here
BOARD_SIZE_CHECK covers only u-boot-nodtb.bin, while the SPL loads
u-boot.bin, device tree included. That is left for a follow-up.
---
 configs/turris_1x_nor_defconfig    | 1 +
 configs/turris_1x_sdcard_defconfig | 1 +
 2 files changed, 2 insertions(+)

diff --git a/configs/turris_1x_nor_defconfig b/configs/turris_1x_nor_defconfig
index 070428ae25e..d8ce4aed4a7 100644
--- a/configs/turris_1x_nor_defconfig
+++ b/configs/turris_1x_nor_defconfig
@@ -19,6 +19,7 @@ CONFIG_PCIE1=y
 CONFIG_PCIE2=y
 CONFIG_PCIE3=y
 CONFIG_OPTIMIZE_INLINING=y
+CONFIG_LTO=y
 CONFIG_ENV_VARS_UBOOT_CONFIG=y
 CONFIG_HAS_BOARD_SIZE_LIMIT=y
 CONFIG_BOARD_SIZE_LIMIT=786432
diff --git a/configs/turris_1x_sdcard_defconfig b/configs/turris_1x_sdcard_defconfig
index dbeb34dacfb..982a6cb0703 100644
--- a/configs/turris_1x_sdcard_defconfig
+++ b/configs/turris_1x_sdcard_defconfig
@@ -29,6 +29,7 @@ CONFIG_OF_BOARD_FIXUP=y
 CONFIG_PCIE1=y
 CONFIG_PCIE2=y
 CONFIG_PCIE3=y
+CONFIG_LTO=y
 CONFIG_HAS_BOARD_SIZE_LIMIT=y
 CONFIG_BOARD_SIZE_LIMIT=1048576
 CONFIG_MP=y
-- 
2.54.0 (Apple Git-157)

