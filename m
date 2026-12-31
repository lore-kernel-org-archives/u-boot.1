Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB55606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mzR1Pdqe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZaRCM+Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FB98406CA;
	Fri,  1 Jan 2027 01:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BaWbqX2_p4rZ; Fri,  1 Jan 2027 01:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 43139406BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767993;
	b=OTFjahE3ns2tTu5noRYaVBKFLMHtgaT0HJinQ5s47RvlqWLHknMD7TkqchIpgJQxIzaW
	 aiLjTLc+eveNsw2YowNf+MG9A3afs0DmLfVbuBP+wIo6DcVPQjU1YmZ3Q0H5oXzq3agSd
	 WohTZpTrfATVMAeOoBaUXos9cuQ3y4YP+M38pfNNi5sE+rRMmjf+pPxLb4IPj0ZfjdKaU
	 46jCZltrToFoPVNQpBL1GTn6Qz8+ZxGCeT89TUjMzPYQ3w8dEuk97hUU3hN4k/hUeADkg
	 wjPCgMKHmWDb+cOMXNS0wX5setp9AEjmdxFXq1NuuVlQhVBT0XRTVfSEx374GQ4/psw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ltjfDHeXu74yOcux+GVU3hz/QaU6PeClK9PDRHBCr74=;
	b=c/xAMjaMgJCQBdL61Q0HJFN666x+a3OPhRi78ee+v8yWr4D7WIU/9YeV9f83xDu3NRHL
	 VesbWzK1Zm+aV9flPgsJKH2+ecME5BMwwgX6e75qZc+H2NluoApHFXM1rsQ3uCrXKraY8
	 XPI4Fvm6mRvr5c462VH5oC+6WVyWB0TYd8StyPKnEGN/BP4j4ZNDYXdUOkE4K43INTZEc
	 D6IdGwfSoIRfOnNJLh/pEnC2naSgGRqiz4OgryN1UtCuIz2TKQo+QKSHxGFuYAzr5axHa
	 gm7AFKCWd/PKBSjvuvuQH3x9OmxAEA9yI+jWg1iKwHERxQwXv92gEofHzqQpMR5WZIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZaRCM+Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767993;
	bh=ltjfDHeXu74yOcux+GVU3hz/QaU6PeClK9PDRHBCr74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=mzR1PdqeqF3kEPacTBCkQTk3e0Ji0o/OCAAakO1Eq61tZOKfqcBF91GsIkYalLwRu
	 Y2TD3GCnUnISgiBLWoLgHWlNeTEqL42dhkA+7dxEMVF42ySu15CcQ2WAWgZUpN2xBQ
	 3YvommKqjxV82QecWoyEr2rJfcIycZS+KKofhvTjEpOCdF1S+8rVd9rP/FG5ltH2Fq
	 IrVgw/Q2DztIe5S7j0ETe580v0j7tVzVngwD8mfIu5kfAWPBmRznYS7wJwzdMl2Kvw
	 P/pN/z9gChJIksxCy+YSoQbNCAKtkdg3ylm1FFmo6/Rji7ZhqUGK4nRAIaVXjODyge
	 NbOHH+bm7CguQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43139406BE;
	Fri,  1 Jan 2027 01:46:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 40B413F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3297C4029D
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7D1kgRN9ripZ for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7C5044024B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EZaRCM+Y
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7C5044024B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 65DA9611D8;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9AD051F000CA;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744995;
 bh=ltjfDHeXu74yOcux+GVU3hz/QaU6PeClK9PDRHBCr74=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=EZaRCM+Yalr96st0iQ74lVqdlH49tZbN71KpHqRtQ95GIaCa61pCLjlsYPj16v2tx
 RaDBlcMUbKYQ2tofsXOaTidWraMBrcQvAY6ZlMNvqnc41xOA9hrISpebb/jaEWPsqS
 1ufqqQ/jRb+Z3B4kROhzHBU53ldk9tpdH/n+6ZfSGQrLZbWNi7Yrw933lfUj5vl3ZC
 aadpu16Txi0grw2Vc4m5Y9L/alw9vyb1JL4YHpIHznEIPmHZPdDFGQIrbMT1y0iIx6
 pb60wDpz8TdwpZEKCCFAKwdw5+cWPpYRHzCfioqbj/CCgfoci9cMIiUwv0e9rxdW9A
 RUVIP1PqdRHtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2D5AD54EA8;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:16 +0100
Subject: [PATCH v3 11/14] configs: pinephone-pro-rk3399: enable USB mass
 storage
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-11-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=658;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=CYyMzrmhKr3dPPd/8cz4pS226MqCOI+IEOfg1jC9JF8=;
 b=0iwZFjB9VAqX3J45YBNtng5CJQ09jw4ZesJcPpGsUx4yXJMwDnxOcw94er8RR+B1wuwqBU2uA
 xk7EMAwnkFjB1AlvJI21FPScHTCSxmIjRNJ93gv50f8O97Qv0JSTDme
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Enable the ums command to expose the eMMC or the SD card as a USB disk.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 262e1b88026..1abccc78149 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -35,6 +35,7 @@ CONFIG_CMD_GPT=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_USB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
 # CONFIG_CMD_SETEXPR is not set
 CONFIG_CMD_TIME=y
 CONFIG_CMD_PMIC=y

-- 
2.56.1


