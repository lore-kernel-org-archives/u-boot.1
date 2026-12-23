Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9781606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=et5QIT3G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGpkHnTn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7927E808C8;
	Wed, 23 Dec 2026 20:14:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THICj-T4SIdZ; Wed, 23 Dec 2026 20:14:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C00EA808E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056872;
	b=tRT+QtViKvuNoeiBkG0Nj33Q+1EeRbOCduYQE8gsMhrb0qR9CIIevG3rBl/hLcNEm69j
	 QiHcJACE1e8lBJtRjLpQ5jsKCegQkd/gLE+5AyvrNpqsNLWSusqz0vELRLeKf2qiB94uo
	 gr/0aR8fp+pGdvgDgUg7zsrwypp7xkdkb2wE3yWoyXiT8QHS27GOOH82No81ZPmB9krUf
	 i76Sg906KIur/runjb3pl2ShEBrF4p8JiKXN17XBlw4Fjb2QscGEqvoosjAzsT7PUSitj
	 GwYqntGjgP1eUV+LmJyvdDBlaESZ0VKI1GHOb+OTPeLWj7XeNpzW0rtAAq4VcLZTChw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056872;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=eio9ODYMfMYtMGmpaMDyf2LsHUTnCg1aFGljoLH9WiA=;
	b=LJtSWhiNzY16jW4iJc22Oz4jtGFDEy30DT/8zhhXfhVsrDyP5gy0tZOiyUdf99RV3AkT
	 4YHkH0K0xycdRHQ5bKVGnEex5dCeDlcIJTAph5Bi4wb5dxBGPtJ2bUMDO28h9j/Xudz7I
	 s342+OKTyzHOYCsTLAjZXq3SxCk/4uYH+dIbqLFgzH11Ol1yPwdHDxQ3yvacQ/HxkZbaH
	 /egHm70WDsAJUF5zcAac9ZLKa2GogkhtqbvABaOIfXGZZ7NMF9dXgt9FJWpqhaAgeV5Jp
	 qZhPWIa9lWRWLOBX+3tC1GAnNxL5opBSiiHLWUSCLoayWi4PAjn7uDoft3VMO4dHD+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056872;
	bh=eio9ODYMfMYtMGmpaMDyf2LsHUTnCg1aFGljoLH9WiA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=et5QIT3GvMsnZLBIAxVfZMxQYZStygaFlI94ngr4AomL0W27nyPJ4+sPPufQ6onaY
	 72y5cJQbf5/WOR/7sDEyxJNkMfGSYYydqrKTG8ldk27+u2mjQIhPz0Vm1JJlhsirbC
	 w7ObpB4g1M/VX7R2BWMKETaAOOlYAs92auwzgCRP4+MMIclxvrTgUMSv0SsMFArGzu
	 rKnR5vVqtzcPQRtR/oqHicpXU5oQEiRYjHSdwKlUCzmyuvmwQqE+erHvVkPy8ox2Gr
	 t2LmvdqEN6qC8yshXt/HKQAQ4tmh5Bm1KpuKdVLgeWEJ8+6DN6DtTGsQHMHX6ot2Re
	 YnvlnHBn5mbig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C00EA808E7;
	Wed, 23 Dec 2026 20:14:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F56432D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0189D40149
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q0MP5FdytV52 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 81F50402CB
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=XGpkHnTn
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 81F50402CB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55AF1447AA;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6B0C81F000DB;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055803;
 bh=eio9ODYMfMYtMGmpaMDyf2LsHUTnCg1aFGljoLH9WiA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=XGpkHnTnRe35aPu38FdrSLPMA8eAWjNTOhFmVzeFyWHHh4uPsqSFH5PZzRZOc0qPn
 O2TAyKJIusR95/Fuf5E129e70sYAv+JCuuZ51OrM4bX8v5vt70KJsrsm2g9fJZxkIu
 l5zNH/cZYVx+ht8Tm+C+k+8xGi6Tx3EeNSzjy7Qqdj+s59664dKBpMJth1Ashi2D4n
 01CJOlcDufCPaLhY72emQn2W0RJW9zvORXlgg9Siy7PStFA5bpommMZrvxhN+mAoLW
 FbpQxVoma6xrZS4brOuH29HFEvzlyMtej4fLfCsQQva1fqHRklAhoi7lQZngGsIPu4
 4FSjvSI/w6iFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E65CD5712E;
 Wed, 23 Dec 2026 19:56:41 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:34 -0800
Subject: [PATCH 2/8] ARM: tegra20: warmboot: fix the flow controller
 register writes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-2-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1691;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=aO2lxf8/dalO9f02cyx50eeJ746CWa0JK2/dRrJvrHA=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66qUPTdSmh28Q2PpIVjluquyb0+9Yn67//8M5ocvq0
 dRAWfGGjlIWBjEuBlkxRRbWBsPU+SfYAgr15x2CmcPKBDKEgYtTACYi84qR4eOqC/KuD46+0dAy
 PSrNdvzszq/mr9j7GsRf/mnV7wizXc/w39kzyLzCeebnlLq7vVacVoxKsVtiy92+flu/4dU/09L
 VbAA=
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

wb_start() passes the values of the flow controller registers to
writel() instead of their addresses:

	writel(0, flow->halt_cpu_events);
	writel(reg, flow->halt_cop_events);

The first one writes 0 to whatever address the CPU halt register
holds, so CPU0 is never explicitly un-halted. The second one, meant to
halt the AVP once the CPU is running, writes to the address held in
the AVP halt register, most likely the 0x41000014 programmed earlier
for the 20 ms halt. That is no register at all, so the AVP never
halts and keeps writing to that address while the CPU resumes.

Take the register addresses, as the Tegra30 code does.

Fixes: 6570438a70f0 ("tegra: Add warmboot implementation")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/mach-tegra/tegra20/warmboot_avp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-tegra/tegra20/warmboot_avp.c b/arch/arm/mach-tegra/tegra20/warmboot_avp.c
index 65bbe1825..6ac1148fd 100644
--- a/arch/arm/mach-tegra/tegra20/warmboot_avp.c
+++ b/arch/arm/mach-tegra/tegra20/warmboot_avp.c
@@ -192,7 +192,7 @@ void wb_start(void)
 	pllx_base.bypass = 0;
 	writel(pllx_base.word, &clkrst->crc_pll_simple[SIMPLE_PLLX].pll_base);
 
-	writel(0, flow->halt_cpu_events);
+	writel(0, &flow->halt_cpu_events);
 
 	reg = CPU_CMPLX_CPURESET0 | CPU_CMPLX_DBGRESET0 | CPU_CMPLX_DERESET0;
 	writel(reg, &clkrst->crc_cpu_cmplx_clr);
@@ -214,7 +214,7 @@ void wb_start(void)
 	/* avp_halt: */
 avp_halt:
 	reg = EVENT_MODE_STOP | EVENT_JTAG;
-	writel(reg, flow->halt_cop_events);
+	writel(reg, &flow->halt_cop_events);
 	goto avp_halt;
 
 do_reset:

-- 
2.53.0


