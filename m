Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68023606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 18:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q9L2F/Km;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yn4ewM7O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCA1A805A9;
	Sat,  2 Jan 2027 18:24:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oku9GpFvwdoR; Sat,  2 Jan 2027 18:24:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3AF0980799
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798914282;
	b=XrpT1tafnR8Zd8vUnQ8bGjCDNgNaeLG9lMy/xqN+1e23l0qzS/yFXGhNbBiIKPYV0iK1
	 NgL8O0TmDut4osC0oNwZyCMUBufoR8s9I7LrO3fwIEfRGEHfzF+wum1eLZtjyRcbjxPH9
	 jUFkOy7R+lInwY52EZc9WjqgzOo7fOOvJ16PmtdMDbEiYneDxiNdeCxETA8FiyKAi1MGk
	 C7zRSRzFOapMc8l5p/RxxitptrlRleV5rGHSnt0ghRnESitoEV4sqOf1d5PLUQFULaeeo
	 TpCowcrwIXrts6yHXeUjNoU5ilZtT9xjY0rK09gWjOLY3ogkXIFgs1295/knz+0PfCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798914282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sy2Ik3r9hTpmc3PsSqOArkYt6Vl7UjE5KpuVWK3Ddmw=;
	b=V1GhVaTIWvP/uM6ohfMHLwrHWsu8W26Z07gAc1aEN5geCqaYy4QxrAvuZzxR0aVt7Cy7
	 OCpHYyE8d2hDCWhkIHREj/D+t4lLY8bKtz45JuTTD6K8dVbx6kkGfTph2Bdq95XV7Gwoc
	 mLQvoXwiFc+Y7CFPCdxpIMC8M6j8mu0/X92glqSw/1T5MOFfF1rcAWTbC3sGYSBW2O4Jm
	 FFYzjRmroib3F7jrAz01Nz19AR6F+gHPwbfkVETLNx7+TvVFlQay6KsfJQ6zPWkaRy5Ux
	 NIkDmVpLNNcD5ro2Tz8N3kmH2N8lufGIxwiTt/aYxUvkOobiR9l4Ivv6Zp+1NhsoRwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798914282;
	bh=sy2Ik3r9hTpmc3PsSqOArkYt6Vl7UjE5KpuVWK3Ddmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q9L2F/KmCdiXBmw80W5U3iNblz/yweSkhN43cDHcC4QlB2Ol8z5ZY3U9Rvsv/XKld
	 HjzIwvQ1VCA5AAZo6zV5a1MzUBYtDSRRxKDd8PRRuRnuotdC77rvAphLbQvo01qxG6
	 z4XcK+kN7sHTYgZwjYe0QXfRmGDY7oQAMaNVKjY+mb8cd6zdX04atN3+wqCVLdqawq
	 S24b/C2iUqM737zL2RDc+HfzIGL9klcpc1XcjJWXlol+rT6ztOCtHcGP9JFC+HN6ug
	 3faU/Dq5ns+ZaLhQ/pwP0QSvX70ygmOIGjlbd6IQFWQ5G32xyqWGacZQnnH9Ekn1/L
	 c2BcMh2fU6FlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AF0980799;
	Sat,  2 Jan 2027 18:24:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E143BD5D
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:50:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2EB940081
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EifBI5ZuwXCG for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 15:50:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 14D4C40073
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com;
 envelope-from=daoen.zeng@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=yn4ewM7O
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com
 [IPv6:2607:f8b0:4864:20::1335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14D4C40073
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 15:50:04 +0000 (UTC)
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-387486ad5abso18006902eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 07:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798905004; x=1799509804;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sy2Ik3r9hTpmc3PsSqOArkYt6Vl7UjE5KpuVWK3Ddmw=;
 b=yn4ewM7OLb3l3d4iRbrtemSB9rB0s6zBZ1zocIWbmviWuIqDGeWUxn18U21SFXdk6Z
 bW4FblY/7diRNtvfJw45iSm85CeXnBcEJQzqNqsm+dIQhgfkddTCWnBnvbjTXSAkZtYR
 6fO4GCg0F1yoTsDPgPHvLvDehYmSFGNG/E8wBNVUAxtj28NVKU4tDJ1rjcC4op+Qjd+z
 pV7HJCxSC6T/Y6RTro1w1r/zt5WCN44WLJxqsPFNLObCH41uba0yUi6owEd9Uq0zFg9M
 oXjPSdUqvRBiELQRxWjSc9UEoYW1y5TlQkPs9mEuzA0Nb4n7v2HE7unxmt9ZPDZqGhqs
 uTGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798905004; x=1799509804;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sy2Ik3r9hTpmc3PsSqOArkYt6Vl7UjE5KpuVWK3Ddmw=;
 b=hveaVDvMc/BW2t4fqLTX5UmbODQ793nc/vSnEonVG8mzoJzzz/JY8LZNtWPRBTYvaY
 gGl8FYvmqcPKooyyUVI1yNqEFS5ODGDdf8C+41o8FletmeRMMLhOVt9fy99mhk/GxXmE
 KhcwO28MiAWbleysfAcqMvFKxkUtkxRVE+bfeZkyI/l4yqZqqhvIZ2PNxCewlxRHQKRT
 y4zTCIc8oxK3aMqOfyA0fNVfKBjgokygtOU8vKVtDm3vpAhT0YY/etiWJWu3BO8vAyGF
 y0S9xoIpIfOVO7zy4wBrRt88i2Ca2cv7f2zldpqjqtpJV37Qg1caYwb3wgB7n/aQzj41
 IzKw==
X-Forwarded-Encrypted: i=1;
 AL+hErF/evYuBj9zOl6Z2KnRy60jVWFWeEwUsPsxCWz1QoFGCQvUWNRJWmig0aHP/ERFoiRRsELQrQo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFKVjPPYVlmZapoxyxtnvZv0R5sFP2pMEe+P1uCFYUt9CNdbzZQ
 62rDfUlO+SMmvhc+vDfMsEwsl1e/e8/eEmFN/OCSl0xvES74Gku2OGQUhfA+4Q==
X-Gm-Gg: AZFdTZdnFBr0+MenbUlPR02MlCMQB3dVNM/EmHiEa6/l3C7uPoMT4Ivio8nDHk+8G7q
 sNzJd8aXJcxZ5tPJJGhqjXBSTxnCNaiE/EysjNa8RtUTqoUnxMpAlVByvXOzNp5ouDQjUWhea5t
 byVCXQ3xEEadfSg/KvjELHUE0bLIA5mcrQ6YWxVDMeCQm6GdiD3+5jwYFbIxp95ccwRv21GVrTJ
 YTQTN3kgUVUBVS77dBUHg0THoib5azRRqKUkXlQZKSJWv5DgA0pHLo6vvvURgKJeWSNju7yDMAv
 1Psl0qOlzjdAYF1nhJvwEBNrBfLsUZYC8xApqeOltxCWk9/0dLHztnGAqwUACPWWssxmJNvNixz
 kixisXcMn4/VE1lR8EQieUcuV4KsfoLoT/2affm+O3C+87FMC3hDe6HdVneSYSSfqNZHkZY52U1
 RTEid/rgmkWmb/7T0zOcJiIFx+2Hf8WCIuX83gOmRspsO0ysUpCKU45zPkFs8shv9iiDha6PdDz
 GG+NCzd0TOWgj8dFUAvlSK6X03IIaDHomRAT+GPf+2lEgb1K4PKWaaKH+1LWYSKAQOach+niiUU
 XcR0O08W5i3CneBIQi3mXHhkmBlZM38R0YFMaDheK3UftHT/cZhoyPBMqDBfQOxXyM8Vxg/rC1U
 rZU9Rr13zDk3n
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id
 5a478bee46e88-38b277e6304mr50765731eec.15.1798905003534; 
 Sat, 02 Jan 2027 07:50:03 -0800 (PST)
Received: from localhost (2607-8700-5500-fa9d-0000-0000-0000-0002.16clouds.com.
 [2607:8700:5500:fa9d::2]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d153e04ddsm111867804eec.1.2027.01.02.07.50.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 02 Jan 2027 07:50:03 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: Tom Rini <trini@konsulko.com>
Cc: Daoen Zeng <daoen.zeng@gmail.com>, u-boot@lists.u-boot-project.org,
 Raymond Mao <raymondmaoca@gmail.com>
Subject: Re: [PATCH] lib: Kconfig: Add the missing TPL_MD5 option
Date: Sat,  2 Jan 2027 23:50:00 +0800
Message-ID: <20270102155000.77938-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102153902.GZ7757@bill-the-cat>
References: <20270102143238.64914-1-daoen.zeng@gmail.com>
 <20270102153902.GZ7757@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 18:24:40 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Sat, Jan 2, 2027, Tom Rini wrote:
> Do you have another use case for this? The VPL code is going to be
> removed soon, and not all symbols are supposed to have all permutations
> of TPL/SPL/VPL defined, but rather only when needed. Thanks.

Yes, I'm working on U-Boot support for the ArtInChip D213ECV, a
RISC-V SoC, which I plan to submit upstream.

On this platform, TPL initializes DRAM and loads SPL from SPI NAND.
The vendor boot image format includes an MD5 checksum, which TPL
verifies before transferring control to SPL. This requires md5_wd()
to be available in TPL.

I used sandbox_vpl_defconfig only to reproduce the Kconfig issue
with an existing upstream configuration.

Would you prefer that I include this patch in the upcoming ArtInChip
support series?

Thanks,
Daoen
