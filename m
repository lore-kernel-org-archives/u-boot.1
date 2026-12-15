Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8681D606A324
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IJkqlFGI;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lTiObsqg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 511D381F9E;
	Tue, 15 Dec 2026 21:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xJuajsmMtZAH; Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B6EC81FA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368949;
	b=O1ewhWCGDRzMl7JDQ/CAjdhovlPgL5ZyrmDsHguDsmSp4MtDHYP2sFHazPpn2AyjCo7A
	 G5PLts2Ai2aoCRGpu5mQX0c8QdUCJ1CetkTBI/OB87zXUtVN5WY17PgRbT0v5xU6YCgrU
	 tgRoVjmiK1A4pP8O4aHRZ85yhLQdY4iVTjOrxz9RBfZFdXYzNT5p60X8ArbUYLBwKvelx
	 ogOrXHSvCMlDrSphFsaiyFJZ2gxmidGnseUUi7/HFlI73gs0PAg8NUpRZIO+S+DSoAqaj
	 cbjG1Db89Aa45bsMuc8K5liIWfQOTTYWFcP09TzpiDd9OoQEeaJxfuI0TeWTRSzjMKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g1rPMLOL1TrQwiPctiFKnOO36pGTNzu6QKU100OCPfM=;
	b=EY5Fjn9Yc06M8PJfsCu3x7L/hTC+oHZTCvYfneG9cyEnPaNLjfg8AsBXcyme29Mvmuml
	 N6rVMSZs5iYWufEyP0Irl0B+uvDhtWiU8cr9nRcnH0nrQsOsNITuGUwDJeNAgQj/QGv0Q
	 a6DJws52OaSBqVEkoW1x+vVhWzbjQzAO56u5SRKW3czNVgM933tqhEHUXBlIrQ0gUPWpt
	 wyvqfomYTAFJnAdFcwYFe/lSKwtKZeDvOofXqqFxe+6UAgCu16sf1NK8MhgI/10XCaDdz
	 J2pik5yUlboGIseFsNgMtexpt60EF7tGzF2QCWm+UkKn4kjXcjone8rZc8jKdvbwsuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lTiObsqg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797368949;
	bh=g1rPMLOL1TrQwiPctiFKnOO36pGTNzu6QKU100OCPfM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IJkqlFGIiJ4F093LN9CuHLlmurBAsoQ8C11Qm9iuL42ytW1S6tKuWQ9ThhNlsxuNJ
	 4vNyJH+UCwXZt5fgNLOY52CSpq+k1kRCzztm6Y8DtTpV4yuot13DhznWDRP47SSIB+
	 zogZtl78XPK3fTnXll008COIwb7ewGkxpBsYY9mpdtzGYTJtms7EslrJmyXhezf/md
	 7flmPZrzpp0t/I3Yk3qhhDZD/O1zbGv4k/Bj8gN44MmoWGxHDVxbTn2NIF8pA3TLsX
	 ywfvhT212JkjoAyVOEbQw4VHEsbJ48ClYb08sRVVCXYt5jvz5r2RWbH3A9+/XeVYGO
	 pniaDZYfdieXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B6EC81FA1;
	Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BAA8E105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A0F7081FA1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TYe6oTsUfFX2 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D740081F9E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=lTiObsqg
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D740081F9E
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:06 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-8643c9b869bso405515a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797368945; x=1797973745;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1rPMLOL1TrQwiPctiFKnOO36pGTNzu6QKU100OCPfM=;
 b=lTiObsqgzNV56gBSL3GOatnokYIRZohyFlu4T0OyDJFwf8dIwmeELxYng6/BdOBw9G
 8O3tthDqxi7/wHjh3t7DoUPdHZZjWYM49TkTfVk2S1XZ+flRRznqRsAth+uopOJFr/me
 uRZvnHZy2ceFtGhpDoPaf5bOgmpxJ9Gv7KwGY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368945; x=1797973745;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1rPMLOL1TrQwiPctiFKnOO36pGTNzu6QKU100OCPfM=;
 b=M5Kp5wbY+iL6JKAbKzpQeF95VAM3k6t+fSY1PKgpKqn2xvBKSdgR2a31X568kmEvr+
 PBSWkWLE6/2q2RBsyoeCqeJ69mDbufAJs56WkuC5AaTZ8JzSovqcnENeu9cgfaL3dg7t
 EuMBTjOcWryTLZCoGDlOdVlx6RdwID5UVxRWFEvOfVFebRgiWvHGDTLV+V6X4qmdaLsj
 wnagBG4/GQ3G+WQ0nmZkvJFfqMLV2cm7NFPVT8kTFmX9G/pA8+HSiYYicd0hU0JxhVyT
 Kwca2yoTVfKC1s4vRGQrP5x8XVDRLgKs4AwH8fo2CxgYZTXeH8QI+Z6FsR0crVkV++LF
 9zUQ==
X-Gm-Message-State: AB4q+uHBUNluAY29uJEAwPSBkB6MZA1KQBVOnc7wRgRsfW3FhrXWQl+4
 BrXJnrRzgXjgOTrYYdnxEpfGWrMGjeG/StpN/EKNhMpG2lQ7RyENWWbk2p1MOnZVdLtp4w24kBw
 L9D9PREh8uZcD7Sw=
X-Gm-Gg: AZFdTZeqOPx/CRzWVc7//1JVoPPjjcjqrcNwwSWhD2/rkLxPRY/EGptA2mD6gksCMwL
 2UoQRXUyOi8semNrAWBw9/vhm786y53xpPnJeaoeV9eOVW3rp5PdcSMHEvuJoacQbzi5GVB2KP1
 94aeBMc4VsqP2qEb9hcQicg7QNzabBOt1UNsNvmTiaJzuF+Qa0AiW6dTkZBGVUjYEfN7Fm93/xi
 VfJA5WCyss6y7LiG9aR8a4VqfmuJpADUJlUHpp/KOXkbsQpj1wGJC4w2yRS60dpQnqIwY6iE4AW
 BK6qNAV80B73QapIumCLWwHmwlviBG/5XrHajOwftria+wojSX/0xvZIR4Vay8jYbFsSRePXr01
 3T5uSmgDhwerzBt/KO+lCmo5a3GhfVoFdIciPsLwVaKl5km7Xb5DEdeoJxVJlxwUabcyd1qqD0v
 eRNJ/Kw214sx2QP1DZ9VPlF7nXfIPngAbjJiW9hYl7VZJGzdEgaZciywpQhwYDdTL3KdBj1Jxu8
 QUy9zJr62gxxhAGWEbBK6C0oexHNEK6s7v93hpS3f9W5XfPAkH9v0eMP7fb1D+nI/mY3b4Rz3lM
 zRwvM7E3AKnqzT1sbw+elt9zzb8ZbeDLFsXEe0B9G9UhlwPm4aBPy6JhXBHL4czv5GWuQeZ7A3z
 PjgUYhQ3EJRgHXmDKky2IE5yV1LGHRU4tMvUTi9iJySUJoNc+/rR8EeS7v2nSeDQe9FgDfHxhwC
 oSpb/mFv1iY9r2Sr7P2QTLlQBdvMsFfA==
X-Received: by 2002:a05:6830:4c05:b0:82a:bf47:a080 with SMTP id
 46e09a7af769-866197080c1mr666994a34.27.1797368945058; 
 Tue, 15 Dec 2026 13:09:05 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:09:04 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261127162927.3545062-1-trini@konsulko.com>
References: <20261125134317.2479815-1-trini@konsulko.com>
 <20261127162927.3545062-1-trini@konsulko.com>
Subject: Re: [PATCH v2 0/4] Dockerfile: Minor robustness updates
Message-Id: <179736894441.528351.12638161152936819377.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:26:25 -0600, Tom Rini wrote:

> Hey all,
> 
> As part of rebuilding our containers for CI again, I found two types of
> problems we need to solve, to make building them more robust. First, it
> is possible that our toolchain downloads from kernel.org mirrors can
> fail and we weren't catching that. Switch to setting our SHELL to bash
> and set pipefail so that any of these class of errors will be caught,
> and for kernel.org specifically add retries.  Second, we should be
> cloning only exactly what we need when building qemu and grub as they
> are big repositories and doing a full clone and checkout is both
> wasteful and can timeout. A future cleanup would be to switch these to
> building via tarball instead (and any future cherry-pick fixes can be
> downloaded and piped in).
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] Dockerfile: Set SHELL to in turn set pipefail
      (no commit info)
[2/4] Dockerfile: Make downloading toolchains more robust
      (no commit info)
[3/4] Dockerfile: Be more polite in two git clones
      (no commit info)
[4/4] Dockerfile, CI: Update to the latest Ubuntu 'Noble' build
      (no commit info)
-- 
Tom


