Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CF5606A332
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y4CD2asC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlSWl+C9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E255405D8;
	Mon,  7 Dec 2026 13:15:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G9epAE6cdYuA; Mon,  7 Dec 2026 13:15:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD05E405D9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649300;
	b=JUa3Kg+mULieDMCV1EKhLqnz/QEyREvmMVs/4XJA1YL/VJio5Xq9vIHtXdNvZX08L6I2
	 4B0jZA6kYB+8MlvSGBCykALSLxAsmmN/3TgvChpUBuqngkFM5eDj8o5wfP5mOy6UGqpXG
	 RnB09NQPat29b4VvHrj6otYPmgAWDHGMtYZzc1uCi5e3pJCN35CXsHJVKNK5vMAWGG/MC
	 kWDEOk0sJBBFgZgiEld3OR1sF8KqpX5aZ3thKX1AjGO6HPZRRCL9W1RI/5NE+KMIUtaJD
	 Rk2SgrjyAD+i+Fvq2Av55k4rLTEGw6rnrfK0fnTlcTt3qUDBbz1TGV9QXdVpLmte6NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
	b=aildDo7e/LdSaWO2OrBaR3jdyDpepY4gbrBBfMldc9la8QmSrIVMTxEhTfDkQX2jPVez
	 /CGTWFpypcdeS/V+Dx28vI18N4irr5YdKONf4JgU1H5AhptjDszZtwvQ0GL3FGvNMgCr3
	 t213FoDRP5iPLChHIeooml2eb+wF0252UXfaML0Ef+fgJHiXL/kHNnawtwFUPFCK11tFW
	 0za/Ie0nQp9OnnZTopB5cBNJeLpk8FKZ6ADa/ISEphDcUiDYsFzmIdooKA6OFoXKBiPKK
	 Q8eLKwOltcAP+vvpzo5s/8kNs/nS8YtfxlFqOPY2cnXwHNwl7SBGzJnHi8HZX4mCelA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlSWl+C9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649299;
	bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Y4CD2asCgUmdHDx3UlVc8litSGlp8JlcMSHsd94Tu/QuqcBW5QAWWVzs5MHSqDAX9
	 ooVNCocEfS8pRH9kxzqYHPxmmTQVcZF6gtcekHUFVx3THxOSU7/YTyBfdtjMgl3LHM
	 fYLWRbjHGJdrtCtOJjTbnLoobr6pvzECZLu5/IKL4EYGOt1dQAVCnqGztJvy8RffUy
	 vFuqPjyezrCUAKj0v7nrYWpFLpBfGHT5yezGtOg4pLZN65LoSygZDowzqZhVNylZgf
	 AYZwSWGR8r3PVCuBm4TSKU/7kgNxfzt8Gp5DrKQyoGBL0VcvsVJHpIKkPXuw+9+YZz
	 JFVZqUeQ4YrGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD05E405D9;
	Mon,  7 Dec 2026 13:14:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89E782FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8772D4056E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UQIbFFNvfHg9 for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC2C840534
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TlSWl+C9
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CC2C840534
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 780AB60CE9;
 Sun,  6 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AFCD71F0092B;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796584461;
 bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=TlSWl+C95FBzW6kMo0o7SCk1rS/Fz59qepFXi7810CnrqUgdTTZIDwcp0LG+uMRd4
 Q9sSRG7OknUmzLx2rD9IOdLU0bHOQe2OtUt9EHdWFrnb4sH05vAODb1Qf0P0BqLsrS
 /I+gxl9gTQ9Is5XErVzXfV+rvmyhAkncl8JbQms0z/iS1ahw5852Y8e21Ar10xyIT1
 2arXHMDHhjPmgv4Rh8jhdTWXMx2Lq6JYxIDkMEqrxfbp5Ug69lh6okeA5RI9ZGhVL6
 oHjfGv2VOTvfhTmD5HAi+v8PZ8klQp0gNfGBmH6d+/7SeQRHURJa+JKQ4GT7a566hT
 i1D3hlyP02t2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3D3A050875;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:12:46 +0100
Subject: [PATCH 1/2] arm: snapdragon: fix PIE LNX_KRNL_IMG_TEXT_OFFSET_BASE
 default
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-qcom-pie-button-fixes-v1-1-b03b055d3792@gmail.com>
References: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
In-Reply-To: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796584459; l=1056;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=UQR7SeYuz54d1sPKyzqAOMKgr7K1+oKMyWA4EA2wubE=;
 b=HZA3rclgHqwaUltNYfhI+nyTHjlEv3e5nYs4+Oz3ACWBGJN9Wwvo127ZsafuuGYlsgey+n4Ey
 Awg5zA0UeNFCcGbVeqhXJAaAt9RwVpbTIdFVhfIloTLStdmXRHXnQGE
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

qcom_defconfig enables CONFIG_POSITION_INDEPENDENT, which sets
CONFIG_TEXT_BASE to 0x0. Because LNX_KRNL_IMG_TEXT_OFFSET_BASE still
defaults to 0x80000000 on ARCH_SNAPDRAGON, TEXT_OFFSET in the ARM64
Image header (CONFIG_TEXT_BASE - CONFIG_LNX_KRNL_IMG_TEXT_OFFSET_BASE)
underflows to 0xffffffff80000000.

Default LNX_KRNL_IMG_TEXT_OFFSET_BASE to TEXT_BASE when
POSITION_INDEPENDENT is enabled so the Image header emits
text_offset=0x0 while non-PIE Snapdragon boards keep 0x80000000.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 arch/arm/mach-snapdragon/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b..595e52c8 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -24,6 +24,7 @@ config SYS_MALLOC_LEN
 	default 0x800000
 
 config LNX_KRNL_IMG_TEXT_OFFSET_BASE
+	default TEXT_BASE if POSITION_INDEPENDENT
 	default 0x80000000
 
 config SPL_SHARES_INIT_SP_ADDR

-- 
2.56.1


