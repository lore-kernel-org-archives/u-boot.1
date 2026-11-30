Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E070606A32E
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 12:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zg0/Zs/K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B764240685;
	Mon, 30 Nov 2026 12:33:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kjBwM_wSnnUk; Mon, 30 Nov 2026 12:33:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04CB5405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796042003;
	b=s/FJ+zjCFHuLs+zlS0zeevQ/irsyKew6GjWO++DYW/qQzZRtRI+Lmni/oiEkLJcxWLAX
	 v+BdKrQyXxD7f8GI8r1WGgB3pfEcUcjNE4EAbouZnc00o01BVu2RN2hDpbQk4TQkSAIs9
	 dLi4jIUbQBLait7cUSOCbwUSLJkoCWDhkfLiK+eKkpLs6x59ugyY9GVCNXMzDb+fPhjbm
	 AEeyERgoDGLq0iNYyWa/QLnRhv3v9g2AuRYq7rZGwcrllT7J1ro0hYsggqmLAgKMBaB7V
	 IaXbVO7h41/97L6khtrHTQAbZBdvRCb1KgF4eqh1/NMARQiSrp7ZztPrbCjY2dOCiuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796042003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JFJw/WcEF+OUYil17kO2HmTUBD7BiDGrbbZEkBUQXKA=;
	b=VSz1T3tC/aT+PwuM3SXksSwF6iRFVSUwws/Sjf28nzGWVuCVPwyDUw7e5Lgfyt/1hjaq
	 WF+9Uhw+uJm0SQhioqxDAN2y9TidO1on5US6RaALJuCU0w6xjeZ55F8cpTns/FXE2VeVY
	 Fd8sNxlnQntaslA3cipuYDQxWzbY7pA9voJb6A/aBqpjTcrDj6EyfDRt1mmc6tN88e204
	 cI/yc2LetmpW+D4Eti9Mz1WZs0Q8adWRYVRA9P+gmFIuYK/C7whLh0N7qI6dULxeqpWrc
	 GCcUAHIlD7IHikd/jzcRAnexQOYsqj+3XX03CfpVZayRKLI15uQiJ9UQ9u4Ld1R8soA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796042003;
	bh=JFJw/WcEF+OUYil17kO2HmTUBD7BiDGrbbZEkBUQXKA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zg0/Zs/KqEZGIWwsIzRrBxjqdB8ZHe70GgIlkFpCbPXwv6+fQeWecAigzfVlRqGxJ
	 hWEtt3uXHjKa7WdkpL6qbRkTS37ch0pXlWooRZ2bOPtzR7TL5czG5lQ6d2h64na2/M
	 YEg+56qeJCA7UwxeZWSJSt5ufOMIpbmBpTFkXp5HT0DcMEFvjEhlAdjth37XttF59d
	 UFYj/cfUUVxtm6U+9yutkQFn+BAyVoB6zfubBw7zpqQEcxVpwcKVHi0qRmKF4/qxRF
	 Cn1opKOpxjbBSvupWuYudtnw/RoLtwWxX/I3FTLRxZY5nFZm5B4l3OOcCMMfQdEOGP
	 gs+n5KJuh4oew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04CB5405E2;
	Mon, 30 Nov 2026 12:33:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CEEEF712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:33:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B5271401E0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ovfOimMcF0Rr for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 12:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 543A140180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 543A140180
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:33:18 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xY0ZH-000000007P3-0X8k;
 Mon, 30 Nov 2026 12:33:15 +0000
Date: Mon, 30 Nov 2026 12:33:12 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: u-boot@lists.u-boot-project.org, Andre Przywara <andre.przywara@arm.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH 4/7] sunxi: dram: a733: Add ARC PMU 1D/2D eye training
 firmware
Message-ID: <aw1tCKAItEYxRVjA@makrotopia.org>
References: <20261125231442.1266343-1-alastair@d-silva.org>
 <20261125231442.1266343-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125231442.1266343-5-alastair@d-silva.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,


On Thu, 26 Nov 2026 10:14:38 +1100, Alastair D'Silva wrote:
> [...]
> +void pmu_vref_signed_direction_pulse_dispatch(u32 slice_target, u32 vref_step)
> +{
> +	u32 zero = 0U;
> +	u32 cmd;
> +
> +	*(__volatile__ u16 *)PHY_REG_DBYTE_BCAST_VREF = zero;
> +	pmu_phy_sec_cal_strobe_pulse();
> +	pmu_cal_strobe_pulse_init();
> +
> +	cmd = zero;
> +	cmd |= (1U << 21);
> +	pmu_cal_sequence_pulse_send(cmd, 5U, 1U, 256U, slice_target,
> +				    zero, zero);
> +	cmd = 0x80U;
> +	cmd |= (1U << 18);
> +	pmu_cal_sequence_pulse_send(cmd, 0x0fU, 0x20U, zero,
> +				    slice_target, zero, vref_step);
> +
> +	pmu_cal_slice_step_diff_latch(zero, 1U);
> +	*(__volatile__ u16 *)PHY_REG_DBYTE_BCAST_VREF = 1U;
> +}

The last three arguments of both pmu_cal_sequence_pulse_send() calls
are in the wrong positions. Its prototype is (cmd_flags, pulse_type,
phase_id, param_code, tap_idx, slice_mask, extra); here the rank mask
is passed as the tap index, and in the second call the step code as
the extra argument. The PHY firmware in the vendor boot0 (the code at
0x4b14 of its ICCM image) passes (0, target, 0) and (code, target, 0)
instead: the step code as the tap index, the rank mask as the slice
mask, and zero as the extra argument.

On my Orange Pi 4 Pro (4 GiB LPDDR5, dual rank) with the changes from
my replies to patches 15, 17 and 18 of your 26-patch posting (they
apply unchanged to patches 2, 4 and 5 here), dual-rank training still
failed in 13 of 207 boots. Every failure was assert 0x00a20003 from
pmu_odd_byte_win_span_check(): DBYTE 2, lane 2 of rank 1 had a write
eye of 11 steps where 12 are required. With the driver as posted such
a failure ends in the single-rank fallback, and the board comes up
with 2 GiB.

With the change below, 100 of 100 boots trained both ranks on the
first attempt:

diff --git a/arch/arm/mach-sunxi/pmu/pmu_eye.c b/arch/arm/mach-sunxi/pmu/pmu_eye.c
index 1c1ebb35363..1d948f08d50 100644
--- a/arch/arm/mach-sunxi/pmu/pmu_eye.c
+++ b/arch/arm/mach-sunxi/pmu/pmu_eye.c
@@ -1439,12 +1439,12 @@ void pmu_vref_signed_direction_pulse_dispatch(u32 slice_target, u32 vref_step)
 
 	cmd = zero;
 	cmd |= (1U << 21);
-	pmu_cal_sequence_pulse_send(cmd, 5U, 1U, 256U, slice_target,
-				    zero, zero);
+	pmu_cal_sequence_pulse_send(cmd, 5U, 1U, 256U, zero,
+				    slice_target, zero);
 	cmd = 0x80U;
 	cmd |= (1U << 18);
 	pmu_cal_sequence_pulse_send(cmd, 0x0fU, 0x20U, zero,
-				    slice_target, zero, vref_step);
+				    vref_step, slice_target, zero);
 
 	pmu_cal_slice_step_diff_latch(zero, 1U);
 	*(__volatile__ u16 *)PHY_REG_DBYTE_BCAST_VREF = 1U;

Tested on the Orange Pi 4 Pro only. The 100 boots were 25 each of a
plain reboot, a reset after a kernel panic under memory load, a
watchdog reset after a panic, and a watchdog reset of the idle board.
The SPL used for them logged each training attempt and retried a
failed one; its PMU firmware is byte for byte the one built from your
26-patch posting with the four changes applied. 0 of 100 against 13 of
207 is p = 0.005 (one-sided Fisher exact test).

For transparency: an LLM coding assistant was used for the comparison
with the boot0 firmware and for drafting this change; the numbers
above were measured on the board.


Cheers,

Daniel
