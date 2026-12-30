Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E48A606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 01:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lb0PCSjG;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HLyU86gN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60335606C9;
	Wed, 30 Dec 2026 01:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9v0t1gdJ0Uha; Wed, 30 Dec 2026 01:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8F58760681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593009;
	b=UV/oNrghvIev899+x3MJTUC5QKniqhBe7Y/5NyraHJaoa9UCy2wDPEyJoJWY9IN5flAz
	 c9gYCUZS1c46xiCaua+8Q/yPT/UiWcEL9u80AAEixl9jF7udun9C9Q3nNhhAj/xfFYISs
	 J0DseSA0duVCBghaRjroVF7XlhZptkzNWOkxLoOocFalGDkr96N9SLAmDhDr5vdMC9z6+
	 L8l/9q4wJQ9n9vt5RGs+DSL2dwueNqUDUglnuzSSU4QWSDhYdL2EaapyhLQ+XvYQvWOyU
	 fE3CJ2tWQQBZ0K25GNs/lNZ8d1Q15Ex8zoGB4miqNCkHdCeDIFzDIRqSxidK+CG5dPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qtgfIT3CobjLRLFPqSBbncZqxUep8YzDsg9PV4yWO+w=;
	b=Dk5I682yKAVZMhqN+OYv2CqZGNHHRipt3Yu2Ggu0+35G5ARsblAkBCHytOtYv7qdTjml
	 X4690Uf1jqOBmwfmrnQuudj7ON9+EN5tkkcXTn9d7P1VnRE2uQ2GlM15is8HxsZCaKnho
	 7MhDgp6QUAEZ/fzLd7jQMkMc+k3Qan3986RD2TWwV48GRsBa9mRpkcabw+S2uKgcxp5cE
	 aXCpi1bwhdxKQWC8sIJ7TVHadGq4iBW2qQq6OJSomgyUHASSUD3sKRbTGblnegwhdamKt
	 6I0uzMPoAVd7L5e+XWccGfuZ2P2retLnoMoF4fHyU0Awn98nDNt7aHBxMhgcDxR7IsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HLyU86gN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798593009;
	bh=qtgfIT3CobjLRLFPqSBbncZqxUep8YzDsg9PV4yWO+w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lb0PCSjG8j6WbjTy+OKo53HPcTXdBGsBKHAL+0ux+VbYeUlnV1pd3kjM5NWaU8YFy
	 YOWLGooSK0ZZkxLC1ts/aqbC9ryqZcVwkaGhcrDjlw+EDwog/5XsnxkVwixPFBX4fr
	 WVQWt0xL3YJh193wLSzvi3oxOBDOcgoBJ/9UIZtlP3nt8CCxVT88/WZ/9fk5NQEC4u
	 vCc5wBrwP2c2mvCeMcWYc8gV2hS8N0xTpz2LaoACf5Xuk4/PlrpwaEmUAJxtIdhyVe
	 ZhfsDwCaTzeNGvq51hTYPdvnazMciP4L94kTc5MsqsTPP33FiqhXMIPkjQSyKuPx4s
	 K8K9QZYhXy74g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F58760681;
	Wed, 30 Dec 2026 01:10:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AE847D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9F64E60680
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TDH22Bk7pga for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E634860661
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=HLyU86gN
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E634860661
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:04 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-7309ee564feso4649972eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798593003; x=1799197803;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qtgfIT3CobjLRLFPqSBbncZqxUep8YzDsg9PV4yWO+w=;
 b=HLyU86gNfhGCTkOgHKKSSkqqc7fZrWwgt66Kas0d1gLJUsjF8202RyxlV0YMytoYwU
 cAWcJZNiGQiWHxdXCqAdhZ+8XpgLvQric8hmfuPK4KXOUnJPR+9yGGLRZoQ+X6zkw7Qc
 6WDdmpYLT2oH8QjooC3xs+QcfiQyN3dXkQ6HA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593003; x=1799197803;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qtgfIT3CobjLRLFPqSBbncZqxUep8YzDsg9PV4yWO+w=;
 b=khJI+rJWAaejFGfB6F6zaKpCTZNTItzW4MEae2oMfuN1/5mSMj6AYFr5Fl5FKcU3zV
 0+yUt8FwaAAWE3VpGR1GNNE0g1JVmzDSUCGfAVBpYVuLlMlrrOlv1fVLZUpjFdLSkoOO
 o0xhgwlu2+mZRQ+HpxLQr361DN1MmX8yeD3Hz4qiLp0+Kx5Nh8zh8Y707bUTjYTZSXSK
 mhVXR8meGj0rGJ0Ic+fZvitKOvZIfGP/zX3JrZUbcrRrSZTNpTxyDAJ/YjKR0xkCdQM/
 e6ybidv4ypVVBcNVFhHKz7NjDNv/DzQJn4+t1kUq5leVC2husPuyP0uFM1cAaSyAt3HQ
 Aiog==
X-Forwarded-Encrypted: i=1;
 AL+hErGXTZSUNe0BoWzrrsUBlkeFPW8HGqzgvru7oNIrqDNI9S+XN05kRO8/cvMX+DX59PDIaOjJY4E=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH5zkDvGSaMqL8Ziqf1iZPXzYqOrxoZzX+3xW3WFo164Yj1K/OP
 C+H224p2+7ZK7Sjmz7kJoituzYOQppQSW5adNW0258U1UmnSwv0FszHpKMJNVswBqR9rlN8kLov
 VRPo/awbpRA==
X-Gm-Gg: AZFdTZds/vJGyK7zFALGZ26P3hcqlZML98+/SmlUftXYEyX5iB0nfK5Hy4/OlmJX+d2
 k1kZMtpMuZvqsKicTiRzc2OMB+t0rju9lPiknr3U8oaGxYfgiX703/nqLWKBerLRRK9oVgNnX94
 UWNi1t6Lm0afanPLxrvqtg9aNh6WuyFUU//b4yyQpJ7WZM4DJrXqhmGDDD22myR+3smCHrT9V8R
 BTPof9JEIPyYrPHcvsy14kmdQldIHVD7+Tb2cAKUuJXqAikByI4OsQoYr8omTqNbKH+53N8EXQT
 IUjv1F/BZdnlSBMAumFA+FMM3Gk25mgIfFijK5ZWsrkbCK993KKYnnKn1VSLKEev49NHYdGcwlU
 LPx96CIxjs0TEl3I+7ubNKZC0ReMZCoT271/VAmbXHXR/w2wpoIrDkfFZxnYPlM6J23mumFAmgA
 n1PEaNiYJF+SQ/OE7kOlO3MpPO1LBd76vq1G3TmAyfjAiK30L9WOhp1Tlu/zNxqi8H3VnF70Cn2
 ehbO3c7ip4i1hnBIqwiv2F8FQqnvETsa4QLPIX+j0CrL1OH3HGzA2q+DsyLaR+ZnaIsulutHQwE
 +wgYYyoS7cgqFLoFQBPgbqamNXwLhFnJrLqEZRjILuf2glRA5DwLA9FYTqu/ZzwkaBxekt0jq/D
 jmG0aOsPRlK6KaVhXZljUnPTNxaZq+c3eXR7mx8F22FIBdkVtRHN8S08j8d0S7sz9Qqx0rggQyW
 outiQNLrWo7Sb/s/UNyLJSNBsHb0z+W+1+/lSQfXN5d0982z9BhMdsmbwnPDHXHLnpBfXi6REGB
 Q==
X-Received: by 2002:a05:6820:709:b0:71b:7983:c1db with SMTP id
 006d021491bc7-73ac720d27fmr9811242eaf.44.1798593003658; 
 Tue, 29 Dec 2026 17:10:03 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd73sm25524839eaf.5.2026.12.29.17.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:10:03 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Dominik Haller <d.haller@phytec.de>
Cc: upstream@lists.phytec.de, u-boot@lists.u-boot-project.org
In-Reply-To: <20261216034901.744538-1-d.haller@phytec.de>
References: <20261216034901.744538-1-d.haller@phytec.de>
Subject: Re: [PATCH v2 0/6] 8GB LPDDR4 support for the phycore_am68x
Message-Id: <179859300287.4103156.10519666886375288038.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 19:10:02 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 19:48:50 -0800, Dominik Haller wrote:

> this patch stack adds the phycore_am68x to the Phytec eeprom based som
> detection to support an 8GB LPDDR4 option in a 2x4GB configuration.
> 
> In order to support both the Jacinto Multicore Shared Memory Controller and
> the single instance controllers of the Sitaras the config deltas are embedded
> into a struct where the msmc properties can be ignored on the AM62x.
> 
> [...]

Applied to u-boot/next, thanks!

[1/6] board: phytec: k3: Make k3_ddrss_patch SoC agnostic
      commit: c6bb0987f535723905a2402dd426b13ae5552a68
[2/6] board: phytec: Add phycore_am68x to som detection
      commit: 5ff1b50eba8d579bf527157a6ce7f98ab5b7d70a
[3/6] arm: dts: k3-am68-phyboard-izar: Add bootph property to wkup_pmx2
      commit: 8f429143ce607a2c0598fb4184e46be74ee1273a
[4/6] arm: mach-k3: j721s2_init: Call board_detect for non TI boards
      commit: 454abc9e25199208413de7a470dd967bb5806b5e
[5/6] board: phytec: phycore_am68x: Support 8GB LPDDR4
      commit: 1204b5fd539b5cc8c6c5df90d8ab15d02f493629
[6/6] doc: board: phytec: phycore-am68x: Document runtime DDR size selection
      commit: 1dd28047edabdf76529b17347fcb3ac7088351ad
-- 
Tom


