Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BA0606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 13:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JEIE2XpL;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=hHHuyKrR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E9636064D;
	Sun, 13 Dec 2026 13:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d8QPGYEpGFCQ; Sun, 13 Dec 2026 13:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D7AE605F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797170332;
	b=aM0QxpJxGorvUSxHAknJ+fFYoETs88ZVd41Q1uChNFkISfLtsyxdrXRfvmUbolsCgN8L
	 gecfvJEd1xSdROnktdcll7biwUAYAGu1a/2MAIT7QH9s5fez0pfwrwVFvHVnZYfXkoZ2Q
	 sGHqSCmgGfbVkmH/zbbA4e4SvgnfgCbVsMMPoKka97jr9FEnHohdjnZ0PwnCajqXDP0S1
	 NbaIA8QMJ+C1yGt6l3XtzldRJzBUBw8hs5vd5NLIW838tPCJ6kQeiWzPvjUhw5Kf6uVoT
	 xfMGFNHYPxSVA4oaCGcBHxNtlebUMJWg8QOPlSY1OqB83X1vVqef+AiovwXoXT6aF8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797170332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/y9D18/QkOn1UMpzgi3ejM/9b7IAKP6fPcKM7RgAP10=;
	b=sMfxZEkM9MSU+z6uBsXi+sjObSadKyOaNmCKMbKivEi/QgTuDMLxpizMVsUMOoLuP0OJ
	 3ogZYdx9sleJCGQtQ15Zo3hD+MNJ37ex2WMwj8NUgnKPiXBlT0TADDxo4LvfKer3z8dM0
	 3m/pm4cvOQNogm2NYnNO/pjT3ld6zxObcl+iumSM8C3muDuGaLN19gHQoCxLAzIJMWIFM
	 PwFcdw+aCXyNaXxl87C4KuYhsBTDoSEEo6ZKylswveFuJkdEuLBDg+i6JDcTv2NZbYjZb
	 5Gx91KCojm34dSlhVEy0oUeL6md9Y6Sa66BhVxlnqQ15We4G+wgnDa8HLDVhdbLtkVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797170332;
	bh=/y9D18/QkOn1UMpzgi3ejM/9b7IAKP6fPcKM7RgAP10=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JEIE2XpL2/72jucW6sIHzsWl6EoxaSCwEFNsgjkzEIe75/zfscrVhDeaQNtO7nmI1
	 h69udaYdDgX70pQMOwjq6O5BaOuMk4hf3EUHjaY7kLwQg6d+2DpihGqTy2ykSi6WWS
	 pk3iF4jXTFi+kIYhKHQIwMs73ROnhHDUaz8dyd0wMrvOdjCef99QhCZoxcxH+gAgUQ
	 UK4Mbv2G6XNkXnAEEGn+4jJZd42qJ7KJiLdbUZbmupeXNrLRxfTRni5Ks9oJkHUB/E
	 2JuW/nnbTUsjkdvCPUX2JK1Bxow0pX+dzTAMjwNRNudF+UhRZOKdmZdVrjMXAf1TD6
	 zzo1kkC6MNVUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D7AE605F0;
	Sun, 13 Dec 2026 13:58:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 408BD364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:58:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3208B80D62
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H0KSbcF1qatT for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 13:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D088E80DB2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=hHHuyKrR
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D088E80DB2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:58:48 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnPzl52xgz8vCn;
 Sun, 13 Dec 2026 14:58:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797170323;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=/y9D18/QkOn1UMpzgi3ejM/9b7IAKP6fPcKM7RgAP10=;
 b=hHHuyKrRWk+zzwqc7k3fkxDqjW+kHGtmL+s0/LbXyK6L0S6rZiy2swWJFe3CHNQTu98yZr
 BALosRLndRJezUz/u6XdGrPeyQIFUq5JFYyblRuTlb8F5yEbKP/sWNvG44HE4BBS0lXw7u
 5zrRPaTmQxzedNJV/qFRaokBICBbk1/YjahSfMl6STNqXr5hTmDvpBeqSsm0LPGn1w62ME
 Ufv7kBUhj+Trqlwt00nqaQCbBO3FLIjH7H23ZpEKtIOuuPdgSkOCvUg7pV2bJY+V3hHnjK
 4Bt1fh1+fBb/ZUI8DnEEaokJ96mC/ASsOrpmh76OVFpFOj4jHwkLcdXlFbnKKQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] arm64: renesas: Disable DM_SPI_FLASH on Renesas R-Car Gen3
 Salvator-X(S) and ULCB
Date: Sun, 13 Dec 2026 14:58:10 +0100
Message-ID: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 4qh9qzsfh3g8zk154p7pmfbcseuxyk5x
X-MBO-RS-ID: 24f6b9b683292723ff7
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

The SPI NOR support is not used on either device, since neither device
enables SPI NOR connected to RPC in their board DTs. Disable remaining
CONFIG_DM_SPI_FLASH to free up about 20 kiB in the resulting binary.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
 configs/rcar3_salvator-x_defconfig | 1 +
 configs/rcar3_ulcb_defconfig       | 1 +
 2 files changed, 2 insertions(+)

diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_salvator-x_defconfig
index e8827847890..257dac42897 100644
--- a/configs/rcar3_salvator-x_defconfig
+++ b/configs/rcar3_salvator-x_defconfig
@@ -68,6 +68,7 @@ CONFIG_SYS_FLASH_QUIET_TEST=y
 CONFIG_RENESAS_RPC_HF=y
 CONFIG_SYS_MAX_FLASH_SECT=256
 CONFIG_SYS_MAX_FLASH_BANKS_DETECT=y
+# CONFIG_DM_SPI_FLASH is not set
 # CONFIG_SPI_FLASH is not set
 CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
diff --git a/configs/rcar3_ulcb_defconfig b/configs/rcar3_ulcb_defconfig
index 748a75a686c..7b6e130b2d8 100644
--- a/configs/rcar3_ulcb_defconfig
+++ b/configs/rcar3_ulcb_defconfig
@@ -56,6 +56,7 @@ CONFIG_SYS_FLASH_QUIET_TEST=y
 CONFIG_RENESAS_RPC_HF=y
 CONFIG_SYS_MAX_FLASH_SECT=256
 CONFIG_SYS_MAX_FLASH_BANKS_DETECT=y
+# CONFIG_DM_SPI_FLASH is not set
 # CONFIG_SPI_FLASH is not set
 CONFIG_PHY_MICREL=y
 CONFIG_PHY_MICREL_KSZ90X1=y
-- 
2.53.0

