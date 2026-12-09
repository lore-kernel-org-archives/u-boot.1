Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A00606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rIfB3Ujf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQW79+Oi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BFD88127B;
	Wed,  9 Dec 2026 10:08:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f9h6gomSFc3E; Wed,  9 Dec 2026 10:08:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8BB7D81115
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810887;
	b=TwqDKlp0PlLA2t/B+A+KLARDVtLtuOyVMpQVC7K1XpBjeSyAUlK0OY+QR+3qravi4vvu
	 /jUW2ao3D8ZaESZ5gPVmEylZVPV2tz5oQFYRWQolRQCtr/LcZk8Sy2poDTBTmO256hges
	 AXDJvFWSyx/00uGmdBrAo/5MjFjEVSV+B54bzETWc2ujHguZ9FAiEU3Q6R9GMDLl228pE
	 pYXGVuCTrq1LjPpqkbktLxg9f+Rl74MRfcnJBMS1IudWtJfYVX/a2QQbzSQm+Uhx9t0iz
	 7JCOVfGqd2BIMWwRRgnBF5Wj1UT9WGb9x9FwLqbxG+Nr+dLvU7VUYFDnG9dZCLg7RwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810887;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WakZnrX7NVIgXRrkV2a6ddoshHVDozh445LGFlPXQX0=;
	b=lSaNRjECdVjsalpjtpcCfUQl6ZT2hKV4VUnX31qREwam5DtMLjUWPEF8Tb8RSdz+veku
	 T5IS9v5V/Kne/e2Hw++RGjvtx5n866iF8ly06tUqpSUwlchRF3+sFueFuNMpTwN1I6NDX
	 D/lAnEsYIkhgsf87sUiGLNHsseNz1A6YWWVA1t9a3lPC2zCYwqi4o3A/UeAUhvC2cWUY3
	 FELuu+MJd7D4r2hb1DMS7fC6weVUnMp5KHUz8ISMGLcHBNu0vkGz42x3OxoWfKRGqr9hs
	 sL1o0dT3Ks7O5CH5PLgugT0U6JzkQW7bsd4iH+Y6QbPzt4fLFL9m2brd8wp/Xj6El8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810887;
	bh=WakZnrX7NVIgXRrkV2a6ddoshHVDozh445LGFlPXQX0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rIfB3Ujff4C385phifN2BHqpG4pjvkj8gKgumBdSGx5pKeQ0iQuZfsbp1ZYWgb2iq
	 uRiSaR0lBDIHD4kjMNvpDEAgtYZNvHukpfpTSQZNSo9+k9X4WH2fgmPtaT+sKN+uRw
	 tiEscJZz89UZccI8E0bONpnkbCdrF2JNYY1TW3Qf3Zb9MyQRLZjwG5uHgVObZLRACF
	 7TnUMnCjOpdyJ120HxSv9FsH2dV8Z2F2p1SL4Wfbo+m7F7mai9Arvc6Y/QsmivwR3l
	 yDNXkei8TQ+3bQB63cwYZv9+VBl10q7BGKSlMontw4fO+p72AZyPrareVpkmhgIS5H
	 KZbg0pCNZ2OkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8BB7D81115;
	Wed,  9 Dec 2026 10:08:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F342D9E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:08:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E4C47400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:08:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qqx538df0vAd for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5355D40076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hQW79+Oi
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5355D40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:08:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0DC8621BB;
 Wed,  9 Dec 2026 10:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 039791F0092B;
 Wed,  9 Dec 2026 10:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796810882;
 bh=WakZnrX7NVIgXRrkV2a6ddoshHVDozh445LGFlPXQX0=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=hQW79+OiNPwtSR7ERfr4d10uV9lmM/SQceEQzp/GIYmRjtpoecMMTL5Szd/FTtARC
 QKMjwmoMsf+QWIwfk6xeRRwzk06boWoVNtSUAXvZz2KDEQCnMrNFOfngDUzAj5WsgN
 U4DF5i5Z2vSaZi/w7GuXxgy0A4VfKKsPlnqVjx7CaHPdGpSPlApi5Y/kMqu4g+3Mxf
 4FYA/TAevZ6DAow4WVfrMeSP0NfVhn60jVjvZa2r7PjbxSkeZgo/2aOvsm/dIyZn65
 4Nr8r0ItjwKsFdZPU4GLF3u5PTiwjWX/k+oO+Oiw3nHbH2s1SQdm45F1jaJaCm3p3W
 EBx4gsV1vSXkw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Sam Protsenko <joe.skb7@gmail.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] MAINTAINERS, mailmap: Update Sam Protsenko's email
In-Reply-To: <20261209054433.12532-1-semen.protsenko@linaro.org>
References: <20261209054433.12532-1-semen.protsenko@linaro.org>
Date: Wed, 09 Dec 2026 11:07:59 +0100
Message-ID: <xhkdbwlpizs00.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sam,

Thank you for the patch.

On Tue, Dec 08, 2026 at 23:44, Sam Protsenko <joe.skb7@gmail.com> wrote:

> From: Sam Protsenko <joe.skb7@gmail.com>
>
> Change my email in MAINTAINERS and update it correspondingly in mailmap
> to stay reachable.
>
> Signed-off-by: Sam Protsenko <joe.skb7@gmail.com>

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

