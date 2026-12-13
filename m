Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327A4606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 20:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vhDGtfE6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1RqdxH3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C364D40675;
	Sun, 13 Dec 2026 20:35:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ESXN4kxi2UTJ; Sun, 13 Dec 2026 20:35:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E215840662
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797194110;
	b=J4lf66E0AslsbPO4KrNQCzeA/ZhWvUA9OuastKnEcHvaTDe9P761e88lw4KkNYWgzIlA
	 cOJFnsdmOpi0e8SZ2lDw3B3Jy9Vq+BZAop2W6zWTYEJ+RL1ebJL+OWZgc4zB1CycEnJDG
	 sOGBg4BrEGQPb1bnSMuoSeXGGmKKRB06/vxCboXlWbQQ5eFF6j7fWpXAuJ42C+m8vWU9z
	 CqpEtDEG9aJl3jVWb/aROOTWM5qPMOtjKNqUj4GqPR+pknZQSTk/M3AZCYkqny3ZsfX0i
	 9QYIDk6/f2dQ1TAGapwIm2Jod52VwT1VTVQGeqae/m0KZzJwI9o2sEF0BpmX2DfGhyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
	b=lEw0hL36BWLyotzt40fvxXeYnLTxs+iMzQF+1PLRBUbppQhdYFaD4J+UFnEGnKdcVXoS
	 jiiyq9U5+LtysefEyutnBu+r3iGaK/57DLblEK6RuSt/p6BcFgw3qc9+ceolWR9Zf4lI0
	 nZN9xc1G1VIROJ29mcAg1kTDrsWTcotbFdebIFV/97bTtE9ZGdjrfFgTSWq0ae3keE6ML
	 I7tOa8kbtrObd61y6rTBgs7yYfLowoFJo5sT+jWZJe/1OYFVEds+nHulL3F8NQETX8/Dp
	 3MiTPh+nq/eFw5KO/GJ3azvSSZ+YM9yZhDvbgTzgkYAO9bMpB4Sz7OExdzQP8PLuggA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797194110;
	bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vhDGtfE6QckYKYx8cQzGZ8IAhq6lOdv22ugphgeaAOXKt0WeE1eUdbD4eSfo5cZ/p
	 yCvl0q2SrSM2lr6z6q7RUX6K2H1bhTjwPHUTT0da5JWdVzWgrTzmtKXnIEVKxizYDD
	 oW54eK/vrlfxAjUtIFetGdwdGW/IRHKFkHTFU0sAJsSri9NHIDRxtu+/UtUTbYLYOq
	 m5W6q/36rCLwtkBP/AhXxVn2JbmwZAVGhn03dIjKOww8Ez8/cwN59kQNV+tL7zUAWA
	 ky+981GsNMyl+TehHbQEmwONHhcqmuf22sPziuOu5a7MEq1rRs96y+oNJxO0z60Ajk
	 Z1Ia+a/ts6wjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E215840662;
	Sun, 13 Dec 2026 20:35:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9652D3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:16:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B6086060C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:16:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id miVDymLx5sSl for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 20:16:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5EA1160604
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=will@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=T1RqdxH3
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EA1160604
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 20:16:53 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 05CC083FEE; Sun, 13 Dec 2026 21:16:50 +0100 (CET)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id A8C688056B
 for <u-boot@lists.denx.de>; Sun, 13 Dec 2026 21:16:42 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=will@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CB98844E0D;
 Sun, 13 Dec 2026 20:16:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27771F01565;
 Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797193000;
 bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=T1RqdxH3nbAlcyceSglxsd03UlHd6lE3Z61Mntahxj1TPphVsekhDA53pcg5cn+q3
 v6CdAZLzY4/l/Ib+tFTUgFBKaASoxMsRrY5j/KeRElLNWv5R4AhNXfVueyXgEq6RxW
 f8A7HxFE8/kYAIzLKIT3APtlnOYV25rabcgy6i2ooMr9crouokBaNj2Q4c9Bw2oz+g
 gdhBOQpPaUBAGsrCJlZ/i4OXNzB6bQ2VwcvOkM4kywklkSmTAI2AajhU3ESco6Jh/8
 63Z44A031G9M5YbXoHyViK5WX1F6+YZZhOcXybSb8co4Ff4BSN7RhcUy1evqVDK75o
 3RpZazyeJ+p4g==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com, palmer@dabbelt.com, pjw@kernel.org,
 Ping Li <leeonion.muyu@gmail.com>
Cc: mark.rutland@arm.com, kernel-team@android.com,
 Will Deacon <will@kernel.org>, cyan@meta.com, alex@ghiti.fr,
 emil.renner.berthing@canonical.com, masahiroy@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, u-boot@lists.denx.de
Subject: Re: [PATCH v2 0/2] arm64,
 riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Sun, 13 Dec 2026 20:15:39 +0000
Message-ID: <179717961062.1334241.11443982487283503419.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261124065650.1968930-1-leeonion.muyu@gmail.com>
 <20261126030233.2546274-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Sun, 13 Dec 2026 20:35:06 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 11:02:31 +0800, Ping Li wrote:
> The shared cmd_lz4 rule in scripts/Makefile.lib passes -l to the lz4
> tool, producing the legacy LZ4 format (magic 0x184C2102).  The only
> in-kernel lz4 decompressor, lib/decompress_unlz4, understands exactly
> this legacy format, and all of its users - the self-extracting images
> of other architectures (which compress their payloads with the
> *_with_size variants) and the lz4-compressed initramfs - keep working
> through the unchanged shared rule.
> 
> [...]

Applied arm64 change to arm64 (for-next/boot), thanks!

[1/2] arm64: boot: emit standard LZ4 frame for Image.lz4
      https://git.kernel.org/arm64/c/d5afcc877f1d

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
