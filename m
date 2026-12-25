Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F8A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VtNU1S6m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9FRAdLU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81AC580E25;
	Fri, 25 Dec 2026 07:53:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jdXldcHccmaA; Fri, 25 Dec 2026 07:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DDDD180E45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185208;
	b=PqpMw8OW70IllrUnMxzRJqEMf0gJEtm9N2ozgT3BWdbdAR7ACAAmCBG/OFGvj/4S444m
	 qzEiseMvTJNo35ByOgLfROMQebUhZk7fyaKDUWPIGuAUHNZExDhUgqPuvqcWWwroATgIM
	 vfXAuLmhwjie8jkwo1G1PtnE82gzfd6XAkzxxByMOzdn0D8zpxg5DtQFTjAfY7F9tQ63Z
	 RXVvf0HIWaIiYGdkqRCLZbgeyGsuhkpBN0oTAeCjq3ywFgm0LusHh1VAgpTgj8tYtR6EZ
	 nPVYqI9lJOupnCTgHJCNYe0p4w1Arwdhq3p7iqXcCmwfzwxTqw54DjpZ3hTbRCPT1Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BJHrS9qRumb1wWweXzMGr3n8H6KAktAGPtbipjJjlCk=;
	b=loma5B/C0qQXl/RnaU6fvLf7eKa4YXMXnCfqN1FFx56hMg/TowePGuUXAEfEKfZ0iQAr
	 M4JHKgytGtPgd3EegQGW4tSQNY3IRBa3Rex71QkxhDNlgYt4iaSs7x3K7JYAbJ00ehn2H
	 eL7uWcQ8DhRgL13UdzDqDVi43lBrbM/qQWOQstXj2SeIxP0ZVNyKDbCs8cHCilwjCYe85
	 sacuGWmApx/uTK0Nyu4T0hWU7RJeS/ajhoYgLZrp9bbrbCpx+EnZzANcvEiq1XRieN4sa
	 08ED/t/yYnZ4RWFkL2imi0LynBrOzke/I4QzCCC6+HxArQj92oxg1+WqCdER2LS1o1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185208;
	bh=BJHrS9qRumb1wWweXzMGr3n8H6KAktAGPtbipjJjlCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VtNU1S6mcAcP5fkYr7a70CapAiUwxy8WeLc6OLDgKp5WL7wScSdXMiO74UPUuDhGs
	 pfnJawbRC8jvTwctOFQRyPPeVka84R6XvLn7Ab9v+iEknN/zVOf3KFR12nk13Em6YQ
	 X7P6hr2kGowxiPZwtIPYB7CXK/1sthz0ZgWB5+IPnvj8Ve4l0GDwKaUfLCnyE0ixOx
	 EuUWmybBloyx3wuX2TkcMuTwfgoZjKL1gAqzPRUugNRiSg/vfO7ukJmrn7hUTp5KKH
	 Ts6EGukT+AviI6CS7f9/cnaSETA5u28DhEXZhkCGf2reF+vQ++a0F1VU7vAWlon2mG
	 lo57/WZrG7u/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDDD180E45;
	Fri, 25 Dec 2026 07:53:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D89BB2FE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CA53F40079
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqASt8tgdAxD for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1603340070
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L9FRAdLU
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1603340070
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C976401F6;
 Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A901F000DA;
 Fri, 25 Dec 2026 07:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185204;
 bh=BJHrS9qRumb1wWweXzMGr3n8H6KAktAGPtbipjJjlCk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=L9FRAdLUZhP5FSnTMhsHKD+Xa1GUX9pMF4ftoj/9s28Pq1R9ltiLQ/vQpU0LSKITk
 x0uDieaF/sTguq8zeG/KLwiIHbU3eDm45Lnx9P7A4AXDYeNx81okGJtCMkDRlJCOzf
 +qbojLLAk7NVrqFB1pcze3hdr1Mu1yr90fQuRVbBwz6rkzmybjZq+rORGzW2zFMBTd
 X8x9FX4TCPtS1pAn0a/j0HZvG+ei6yFjrNMfxAlQkTaLu3zrK3mpyuZtrzDAn1paTG
 DL+8MGbbLBnKLC+gQDf1gRDGSR8UVI81wAZkB43aXpOUpUiekhnI9BW6L3zQmAMzEm
 pqFVYBKcfouSg==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:31 +0800
Subject: [PATCH 5/6] configs: spacemit: k3: enable mmc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-5-76fd472c3536@kernel.org>
References: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
In-Reply-To: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1764; i=dlan@kernel.org;
 h=from:subject:message-id; bh=I9QL1JNZr9FF8lHCvniihGeCtx4yo3dOrtvieoici/8=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDencahMcmUqT97ktSGygGu6ddqIDLF4Y87d
 epCQxEAgRCJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g3hsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+25/RAAgDOc5wTETIc4cTwO3n51pcaJB6ljA9CMg5NchpsicLLEN0lJ9m5bj
 h/BVJhTw5oq0gxHvfArrApmpeV7v1Yvjdm7mW+17Znx58+FlEfD/qCoD+E8L9Shd0BcoPqA/HWO
 MrzaeRtnupiWjV3JvX28u0MmFI0S1b5fbEaQP3R9nsQDIXg+WhivpTkudTiNlCQqjkaNSXn/vcT
 9oF3YpVNCWRxdghC747k4i7ghD+Rn4r9NqYqNUBAde1QD3OHVK7SFr0WLp1ddm+b9i63UujuqmL
 hYkmDqhn+DX01xezDcusVXzjPxc3n/HCxkyo3F6O/UwP1tI6BQRaKdF+uBZRKcwTEE+jHccX3M7
 Gi6yh1c6r3xzLi04+RPYRgG02T0aIFK9ERUTa81283iR199+f6FTBTnkLPkDWHiXzQk9v/VEWLS
 aDxCeTRCKxMQn31pX2DwzcHtEFD2MOA69GAGR6y4lPNPUBtP3GqTEIjapXbvoVM9dEZADD8CP1C
 0zYVnFbkFahtr6+5ilDlBIT/OG+bi4UzhwEOGamUOlATgZiQBmS+HncGs+4M+A5zmqv/seqdqUc
 kmzMOw/sSgaG9/HXRcRT3D3dj1ZftwuNIuiGjBi8UaKgN6l8j9eYVUNTJ4LRty55RsQSuDaQ8Eu
 YG4lAnJW69zIqwwOmzXLVu9aP/5SKw=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable MMC/SD and UHS, ADMA, make it able to boot from SPL
to U-Boot proper.

Configure MMC/SD raw mode to read U-Boot proper image at
sector offset 0x4000.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 configs/spacemit_k3_defconfig | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 04f9dd0124a..125f132f166 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -11,6 +11,7 @@ CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_DM_SPI=y
 CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-pico-itx"
 CONFIG_SPL_SYS_MALLOC_F_LEN=0x20000
+CONFIG_SPL_MMC=y
 CONFIG_SPL_STACK=0xc0880000
 CONFIG_SPL_BSS_START_ADDR=0xc0851000
 CONFIG_SPL_BSS_MAX_SIZE=0x1000
@@ -45,6 +46,8 @@ CONFIG_SPL_SYS_MALLOC=y
 CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
 CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x102400000
 CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
+CONFIG_SPL_SYS_MMCSD_RAW_MODE=y
+CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x4000
 CONFIG_SPL_I2C=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_DM_RESET=y
@@ -56,6 +59,7 @@ CONFIG_CMD_TLV_EEPROM=y
 CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
 CONFIG_CMD_MTD=y
 CONFIG_CMD_UFS=y
 CONFIG_CMD_DNS=y
@@ -83,6 +87,16 @@ CONFIG_SYS_I2C_SPACEMIT_K1=y
 CONFIG_MISC=y
 CONFIG_I2C_EEPROM=y
 CONFIG_SPL_I2C_EEPROM=y
+CONFIG_MMC=y
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_SPL_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
+CONFIG_MMC_HS400_ES_SUPPORT=y
+CONFIG_MMC_HS400_SUPPORT=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_ADMA=y
+CONFIG_MMC_SDHCI_SPACEMIT=y
 CONFIG_SPI_FLASH_GIGADEVICE=y
 CONFIG_SPI_FLASH_WINBOND=y
 CONFIG_SPI_FLASH_MTD=y

-- 
2.56.1

