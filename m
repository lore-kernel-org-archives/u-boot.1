Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A7D606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lP0CflSP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHbHHube
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3934B60AD8;
	Tue,  8 Dec 2026 22:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MrS0FHLCLb8N; Tue,  8 Dec 2026 22:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37BA560ABA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796769414;
	b=eYLJjJ0zzg3APQ/nYa+VIGmxNes5IZHDjKZal46Kwses++l2DOfHRPT9x6TouOBtFHD4
	 g4UoA8LW8TQ04q0wf0qMBuuoAe7sx8BjeQ0y23XEuHpEmK3Dly400LX7l6ug1TzD0tNbU
	 OPqHeqs62zJS6Amsggaz+HstoVlwqCrShAuw88EZaxFmubqDmkGzkcln9ej2xn2QEcyTp
	 cljVGdkyCX+XU4jum9sL5Pr44i+EXFmnUXDxFB/MkBeXhaE+C8033aOaNBzXY+gFqrVzN
	 lgGJZqNb5sCOVldBgV1b2z98OIfNx9Bqrggr0YGHkJgbX7iava5VN9hHjA5FoDbPZpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796769414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sNqY3H2N24ORcCJMtP31AsUnyGvlg4Wy7lNEOpjJVSw=;
	b=Ma1mZUoGBnR7S96ha/hSWPsFYgLFfa7lODJ52TWXhAw0cUUPGZUcZ2fNiMOLTr8kPQA4
	 bcKmpewciBxRhxLxH8QoWzaCgFhBSVjPm2cY6XVSwfSF0bLr3x/AJWy17WfRLa9LGrzI+
	 qwZ8q4Z3xUeVN7pEyh2Y8MlbtCIrFlREyiL0K6i+6wTp3MYVcEgVQBann8r8U0jnJtIGL
	 LJdJbmMPXiMZMamokrKnnvJ+VyrkKmjDL7RwuVy/gHNMGbN46FPYp6+yC+78V4/gA3Cl/
	 8AVk+1Ss/UXNXzNWSZswRDE2oujp+s7isa897Jh9jQJ8EoQfOBAzeKtfm+nSlgqCaiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796769414;
	bh=sNqY3H2N24ORcCJMtP31AsUnyGvlg4Wy7lNEOpjJVSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lP0CflSPdf8/I5GWWw9PIWjrmcFkM7Axl6hDR8oo9fJPM2ui+Q0GOYargvQPwAysT
	 gSrnadR5B1Tse0dhBpB2eeGkhcRFv6G4JyY4b5KNd7MDeWttcCVaJmpoODtD6WA2Ga
	 D4/gLdsRKx2bd2/vRq7l14vcs1lNpHFOQYFj5zcDLtY1NH1lDHQxvc0amdOym4mCrT
	 Y/iAxeYU+I9PDyCBswQF3e46plZmM4DoQVEiFqfQO+UphgkyfqJkSAPghhdTVHrkl4
	 eZvgCLv4hcIK9Ot4Upwvn+cjbxwWNQ1GGYTWoSpIPxQshTQoXC4om7MXmRtmkKDP38
	 ZgBi4VtkzECqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37BA560ABA;
	Tue,  8 Dec 2026 22:36:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5BF8317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8BE9980CDA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tJKQb2PJFl2x for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F49B80AA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22b; helo=mail-lj1-x22b.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=CHbHHube
Received: from mail-lj1-x22b.google.com (mail-lj1-x22b.google.com
 [IPv6:2a00:1450:4864:20::22b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5F49B80AA2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:36:51 +0000 (UTC)
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3aff2ab0808so2212051fa.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796769409; x=1797374209;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sNqY3H2N24ORcCJMtP31AsUnyGvlg4Wy7lNEOpjJVSw=;
 b=CHbHHubeD5swhkDFyoJ46u5cLrIYl9Gymjn8HdIfAp61fxlIKWeyfsTcX3j75YXqCJ
 bxWvFDC6KC3T5LXCBYCcHgDmmM9UNvRJtQcU9nly5Rk97yPSiYT1JQFpS7TttWiP2P+Z
 KUeMsG1MgxhedmSjgQ62iF+HX3t6hrMwMHm40ZkEzQr7PALhZOUT7KIUQafPbSBnL/tO
 eTLTcjM5tp67i7RGucZKOtEIHOXHmoy7xnBEng5VjzBbrznlLga2V6MCdfkmSAtZu0op
 cLfJRoCX9bTeB9MLWlllrO0CD2Nn7MvFNY1YeQYpK4rFe5wHxMdtXZfR8agx3qshkfxM
 FcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769409; x=1797374209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sNqY3H2N24ORcCJMtP31AsUnyGvlg4Wy7lNEOpjJVSw=;
 b=2ofWi52rycq9xA5WHTMheL7f0lzw37WKm4nO+iKLGIqwtspfDsrHbxDgAXfGFMANru
 oO8KlnmMViqGr7X/tDo9YL54KZ3kAasRSbda/LDNdR1kf6SbttLCZY6GZb4N5fNd4ETu
 p5haxrscJy/Ip7mV+s1L08ZBLXQIJnI3hYkNdeip3WgxVz3/V1N/BE8lD+HlcYlZA2qP
 N/ypt3R8qeVjGNUBoL8PVs2jYKxnV/oQSVS0bx3SORAG+NmlK31GcCx4q95KibCcvNMq
 D1DI9UP1tyLhb+zGQn0IH4Jc6rqW2+Za5B4ZjrCn/x0Y6VpZaF5/ZCHmW7YJ6VIDRAjw
 lPJA==
X-Forwarded-Encrypted: i=1;
 AL+hErFsQ//fd57O2RlSZ6CTiUmy1vn4vVqVidRGvf0QSoE3oY2AIJFrHomwCAzc8G1PteWwaB8LIdk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEUgJRkakdfTRRYk4lB/o2kMa9jFec9yU1kxwcwpydgduenUS/S
 saNkLQ/f+S/zO8wmHBaLbPcdYjRMFoy9ecxQ1JpNBOuHgMda98rqDbHK
X-Gm-Gg: AZFdTZcH2eBOGKzHHBwLrcQHV659FNVzpcWpOW0mal3gUUSpN3S4wGTiaEEHOVowANu
 vm+OqdhVQ+OfLBe/fVel2dXO0uaP0rfGsrU2dEf2O2lcwvlgUmpme6/ILxz/CGgD9GNIpgGuBKY
 74/s36JbQ9hf0+dqtDdp0kX6dxcfLsEUPUEasR78fsd5oXRlxa5hsjbg18bmixXOU3wzAlcd3R4
 J2ZZiJVdQFaltzbCP+jPycDlj/G21PQGu5dUoZ1M4MX3i0EAt6+ZWRqrivdE6lM+n4KZCw1c2G/
 PEQQjimK/G+ywlmXKEUU8dnn2lVldKIXS62/MCXNtzT2ipsuh2MOWp6wVJR1KdlfHA/DEzP7OCi
 /NCw4HGNoA1nnCWKDNgTtukwN/T8SbX8zzIHvIZ7Z5349I9dmaTqBi/7JOOFVOnTEvSSPqpy1Td
 eOZVBpuazND4257kH0i7MBkLmyK3F/zL0ZorNboZ943aJsCv6oIea8ZpRRjDgawlXoI5NuvPMfq
 q9PChd0TIWUen6Do4b7sCDwjV4IrrXMPFL5ptalNZwo1PbENgkzrCOPohlB9l6LUhtozw2lFlQN
 xcHEaUG1CYFPk5BXTRJhoezcscNMQpENW5qg4vQki0kFNxsoZEJDv7NjGQCbUiMXM5c=
X-Received: by 2002:a05:651c:19a6:b0:3a9:c840:10ee with SMTP id
 38308e7fff4ca-3b0446a6b38mr1614251fa.5.1796769408761; 
 Tue, 08 Dec 2026 14:36:48 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 38308e7fff4ca-3b04586445dsm933781fa.24.2026.12.08.14.36.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:36:46 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Hiago De Franco <hfranco@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>,
 Indrek Kruusa <indrek.kruusa@gmail.com>, Tom Rini <trini@konsulko.com>,
 Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>,
 Andrei Lalaev <andrey.lalaev@gmail.com>,
 =?UTF-8?q?Jo=C3=A3o=20Paulo=20Gon=C3=A7alves?=
 <jpaulo.silvagoncalves@gmail.com>
Subject: Re: [PATCH v2 2/9] riscv: move T-HEAD cache operations to lib
Date: Wed,  9 Dec 2026 00:36:36 +0200
Message-ID: <20261208223636.98091-1-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-milkv-duo-spl-v2-2-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
 <20261201-milkv-duo-spl-v2-2-23f9131f7b73@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hiago, all,

> The C906, C908, C910 and C920 cores all implement the instruction and
> data cache enable bits in the MHCR CSR. Move the existing TH1520
> implementation from arch/riscv/cpu/th1520/cache.c to lib/thead_cache.c so
> it can be shared with other T-HEAD based SoCs, build it only when
> CONFIG_THEAD_CACHE is selected, and select it from the TH1520 and CV1800B
> CPU support.

Sorry for the delayed reply.  As you may have noticed, I sent a series [1]
that also moves these functions to common code behind a THEAD_CACHE option,
so there is an overlap now.  It needs a bit of orchestration, and I can easily
tune my series to whatever we settle on. But before suggesting anything
specific I'd like to hear what Junhui and Ziyao think.

> Use csr_set() to update MHCR so that only the cache enable bits are
> changed, and add thead_cache_enable() to set both bits in a single CSR
> update. The C906 does not reliably bring up the caches when the bits are
> written separately.

About the single write for both bits: I have not seen a cache bring-up problem
with the separate enables on D1 (C906), and I could not make one happen
either - I added a self-test to the SPL to check that.

Did you see an actual bring-up problem on your platform?

What I did find is that the vendor code never enables the two bits separately.
The Allwinner boot0 (lichee/brandy-2.0/spl/arch/riscv/cpu/riscv64/mmu.c)
invalidates both caches through MCOR and then writes MHCR once
(csr_write(CSR_MHCR, 0x11ff)), and the T-Head test-bench startup does the same
with a single csrs 0x7c1, 0x7f; the OpenSBI standby path also writes MHCR once
to turn both off and once to restore them.  None of them says why, though, and
the C906 user manual documents IE and DE as independent bits with no ordering
requirement.

So the single write is what the vendor boot code does as well.

[1] https://patch.msgid.link/20261201223345.475507-1-indrek.kruusa@gmail.com

Thanks,
Indrek
