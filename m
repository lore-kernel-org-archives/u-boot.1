Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68F2606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 20:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nkjKnuM2;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=A0VthVTn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 748F580ED1;
	Mon, 30 Nov 2026 20:20:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z6AgsThULASb; Mon, 30 Nov 2026 20:20:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C45B80EC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796070026;
	b=Y9x9UFn5KJpHCrqmLnU0HzNNtC7S08A+Nh01A8wtoINKbngwN8pihVgEH3DPabTKkr0Y
	 RZYGoPXm/8jCpPJZg33W1OyOKerEbBx5MyW3OG02IFYzA4EY/vewiztttyrC2e26uF+v3
	 Rl+2dP0+cPQ2fw6lgR/2kjRMht3u1iC9yxMFL6LBFOks4Evp7VXPCfUTuTWeCkSQuaUnj
	 u7+pqeh8WhVJ5+6j8frrhcXjfasmHl49KrxaLiU6eXAb3lun2FhlmWZNUolO+IE0JNboK
	 E7tpgyu0M7LT+0ByclFH/CcDgmNg1gH3Kq33bjn+jKqDyALxrw1p8gqLRspnBS+IDhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bDgz7BlDaS/bh6whWUhPcgo0Yux6hqErLvBxZPA4YTI=;
	b=FNXNx3AxSzPnw+tgei+z7CYUjovcOVaYa4Qgt/NQ2OI80kE6LHCNEzP0lxPjsfs1c4q0
	 QsHnXjpI/UigMDhXnsd9mXnfU0iYUqOodUls/Hx8q7z+6dIoiZXQCBiDPPS4C6rkPu0Dy
	 cSwfvFyERDIKpHZVksQmwdzLCR2t/7moFkw7xUcVDMzcyObA+99XzPjjfovBVwgX8HY4C
	 XVE+HKEYXBWdULIyQWvfFPGIspNCVsfjFBJ+sAaIgbc0nd9hA74LsruZNAasFDaobc4wH
	 yv5qSJpADlPVdwewyrM+I2zQ8NhQrwZf0+FHNKhCv5jeeW95dbAdmfj5QiqS112sYgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796070026;
	bh=bDgz7BlDaS/bh6whWUhPcgo0Yux6hqErLvBxZPA4YTI=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nkjKnuM2jBpabzh0HsR1UwG2LCRmrkjnnDyHt1xn1DT6zXfnjUZgMCWnJeDWgFRAa
	 w4aIIL7c1uylFpgVneb/pvzM77ea/Dw9NAyRAS7Nb48h14tOTy2XdytU+bzhm3liIM
	 6DcabkiGZPeYlODpQEuozNQQPmIcoehEDphC1MLfZSKtDd3h1HOPNBVse5tb3GhpJL
	 yT6pU9jJwdhIW+IRmInZKRi83xyvO3eTe8AnU/20oyJm1n+v5UHeoUX9QNkCOFa2nz
	 J5Gdoh4dN1F0iya8NxtKv3X0VHVkK1fWoqcmIsFHqXTcqsV7eVrV0VQVeuQXJnBKM9
	 WkTCGT4e0ZTlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C45B80EC6;
	Mon, 30 Nov 2026 20:20:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3561BD1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:22:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 115524030A
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:22:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3-bVMRtHdB06 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 18:22:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5955740246
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=109.224.244.105
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=109.224.244.105;
 helo=mail-244105.protonmail.ch; envelope-from=dockseed@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=A0VthVTn
Received: from mail-244105.protonmail.ch (mail-244105.protonmail.ch
 [109.224.244.105])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5955740246
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796062565; x=1796321765;
 bh=bDgz7BlDaS/bh6whWUhPcgo0Yux6hqErLvBxZPA4YTI=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=A0VthVTnj4DMjdSa9Lr8/j5I+AW3oDEZqIXa23sR6QvwIzEoLaPcGRsPoNCs/sAvZ
 MDIptr3UqDD3AuFks9jIVeE/Na3vhMS5hcye2VgKOpZH2iPOJ9OQ1OSRpkXsK5NocG
 Vn7PhhPN3O9MGgaTg73WkIJ/0XoosihAmfrPhh+baS9prIvDyBPxsrw1voIjYxfzWQ
 h+W1ZH7ssW3dYvPi3LT7IaLkViaX2ljRM7DLz07CtiPOSqHqMjvgbHs2OkWW/52an/
 BdYpS7CYwhds7KgzFSSJeWcDqbtsl77YtFlzP2KSHuS5yLYexexp70FWrW/JuSjsEV
 G4PigOo2FMs9Q==
Date: Mon, 30 Nov 2026 18:15:58 +0000
To: Alastair D'Silva <alastair@d-silva.org>
From: Norman Herms <dockseed@proton.me>
Cc: u-boot@lists.u-boot-project.org, Andre Przywara <andre.przywara@arm.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH 0/7] sunxi: dram: a733: Add clean-room LPDDR5 ARC PMU
 firmware
Message-ID: <uhghvLrHIpDoc37rzZEyW9t88nb2fwmTcaXsiEpXPBuLGk00hQOlOzEvahLDSLEnYw1Lyk3Eb5pOFviSrKbaiKwdrln0MODTWng8rAuSeRQ=@proton.me>
In-Reply-To: <20261125231442.1266343-1-alastair@d-silva.org>
References: <20261125231442.1266343-1-alastair@d-silva.org>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: 63007fbadb773f3b2056d80c714233ebbd605734
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 20:20:25 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Thu, 26 Nov 2026 10:14:34 +1100, Alastair D'Silva wrote:
> Tested on:
> - Xunlong Orange Pi 4 Pro (6 GiB LPDDR5 at 3600 MT/s) via sunxi-fel with
>   the companion A733 core bringup series stacked on top ("DRAM: 6144 MiB"=
).

I ran it on a Radxa Cubie A7S (6 GiB LPDDR5, two channels, MR8 0x14 =3D
1536 MiB per rank) over sunxi-fel. The PMU C sources and headers under
arch/arm/mach-sunxi/pmu/ are identical to this posting (only
build_pmu_fw.py is the older version from the 26-patch series); the
SPL side is your 26-patch A733 series (dram_sun60i_a733.c) plus a local
A7S defconfig. DRAM_CLK 1800, the AXP318W rails set to the values I
read back after the vendor boot0 on this board (DCDC6 560 mV, DCDC7
1080 mV, ELDO1 1075 mV), pin swizzle taken from the A7S schematic (it
equals your tables).

Result: the dual-rank training fails in 14 of 15 power cycles; it
always ends at 3072 MiB, and with DEBUG on (9 runs with the extra
print) the log is:

  DRAM: PMU probe training failed, status =3D 0x000000ff (mode=3D0x0010, as=
sert=3D0x009f0003)
  DRAM: Dual-rank training failed (-5), retrying single-rank
  DRAM: MR5 mfg_id=3D0x13, MR8 rank0=3D0x14 -> 3072 MiB

(The first line needed a local change: with log_err false the probe
path in mctl_pmu_run_training() returns without printing, so I call
mctl_pmu_log_error() there before err_stall. The rest is DEBUG output.)

mode 0x0010 is PMU_SEQ_BIST_SEARCH_WIN, and assert 0x009f0003 is
PMU_ERR_RANK_BOUNDS_BASE + (2 << 16), raised by
pmu_cal_channel_rank_bounds_verify() after
pmu_cal_rank_margin_window_check() returned 3. A dump of the DMEM after
the stall shows the stage rank index 0x406 =3D 1 and the stage slice
index 0x407 =3D 0 (slice 0, channel 0). In the eye buffer at 0xdc8,
rank 0 has sample data on all four bytes of both channels; the rank 1
buffer (0xdc8 + 5280) holds 0x7f 0x00 in all 128 sample bytes of every
byte and lane (only the last trailer byte is set). To me that looks
like rank 1 was not measured at all rather than having a narrow eye,
but I have not found that in the source.

One cold start (board off for about 21 h) trained both ranks and
reported 6144 MiB. I could not repeat that: 2 min off, 8 min in FEL
before the SPL, about 30 min off, and a normal vendor boot right
before all gave the failure above. The vendor DRAM blob trains both
ranks on this board every time (6144 MiB in all 202 boots in my
console logs, again today).

Second, after the single-rank fallback the size is reported as 3072
MiB, but with DEBUG on, the probe write/read at 0xc0000000 (inside
those 3072 MiB) never returns; the SoC hangs, 10 of 10 times. The
addresses up to 0x50000000 pass. The driver adjusts only MSTR and
DERATEINT for the rank count; the readback shows MSTR 0x01081008 and
DERATEINT 0x101 on both channels. I have not checked whether the
address map should change with it, but a silent fallback that hands
on a size that is not fully reachable looks risky to me.

To be complete: this board has a known DRAM defect (a few stuck bits
in a ~1.6 MiB window, kept out by a reserved-memory node). I don't
think it explains a rank with no eye data on any lane, and the blob
trains fine despite it, but I can't rule it out with this one board.

Does your Orange Pi 4 Pro have two ranks per channel? If it runs on
one rank, the dual-rank path may not have seen silicon yet. I'm happy
to run a patched SPL on this board; logs, the DMEM dump and the
register readback are here if they help.

This was worked out together with an AI assistant (Claude).

Thanks,
Norman

