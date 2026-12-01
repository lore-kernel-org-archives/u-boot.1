Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1639606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DxhkI/oO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGcHfz28
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 993CF81E49;
	Tue,  1 Dec 2026 22:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HsAFMV59Rmcc; Tue,  1 Dec 2026 22:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF3B681E71
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164441;
	b=k75wbe8bRLodu3RD9B2XDQG/5//EPqwokEuJXzCuqA4TzuB/YhKXPl3A1nncBwIBX9I9
	 VxGfm5itm3ovMKLcP0g225odbLcUuMP+takTjKtdQR+OoJQsI+sPCCfaV0HrhV9wbpXoZ
	 9EJ7jiBM2+AkHRZWauvp9Eq9bKuXewF8dkLU7yrJjLjuum6WoxTI+DlZmJXMNjPcBxQRt
	 XpDPyJDUcoE95K3dc/Owdv4pEh7kBS+F69ciguYkD17/KvuJT+z0bcFEi5qvN3vESBU7D
	 VopihmAzSo5qRiKNlZxJVp2SDyV8t0b/1uN5TKUw+dryRVZP8J3K+/gw/FkgDNHxlHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nz0+hiRzBcZIG0f/fg53AYPM3SURNEnyXM6uSmVqP44=;
	b=smkVeViOn54SsVS6A7IKFJgd/lg0eesoBS6LsmmuG9TI0e+xUHaznxyb6rzENrTYqise
	 rnl0rxsxQmaA5qKuU70r/dXDdwzVog8ehjbnR6i45Ko1/7Duz9bf86fLRIQgtU41zsZqM
	 tucGTMlLBUcaGHOpbanGbtvX+t53FfDxkjrcoQPYXtCmCJpLbNS24xAYbflKqNDhGxKz3
	 cjF6EoroY0C2XPvkCcRLRodMTnh9hgty//tD1eDIQ48Z1uCSy2iwzlIcha+qLqDJrhaSt
	 g0C/mQcBu2BpneAikcsscG+JMhzC9SBjFqf4wKFoH5Kz1f++Nt4b479aAekGAjkshzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796164441;
	bh=nz0+hiRzBcZIG0f/fg53AYPM3SURNEnyXM6uSmVqP44=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DxhkI/oO395eVhyz8N6R3eREmv2thl9mSLtkjOUr4iJZJkKdHBiy8KNkAuQb0A6rt
	 qk5SV4CkYOJNvYZUfuAWQphXPKVuek9jN+QZv/crQC/mMW0GHaGbSwcBOph1/ErLGL
	 Z2ETf30yeWgYaI9Dhm4kBvtraMB+3/ISe9d5X760CGbuJYXUTM6mJCJ9jJ1BOuLB3f
	 hhz9E8sdAT0430Jx+F7gFLTGrruU4lUnDCdiQH6k54zJ+suClVrG1vCnP7facv7sMM
	 Eg/0ixwExbKSIVco62QtFhZG7CSQJY1y8QBnwfVJn09LfaiA8biuDdZo+imkSmP+Ad
	 ylcmA2m/0ehiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF3B681E71;
	Tue,  1 Dec 2026 22:34:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2D432E4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:33:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4BCA60771
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:33:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QqDERLBaph54 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:33:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A158F60730
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=dGcHfz28
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A158F60730
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:33:58 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5bccecba199so11963867e87.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164436; x=1796769236;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nz0+hiRzBcZIG0f/fg53AYPM3SURNEnyXM6uSmVqP44=;
 b=dGcHfz28RM530AfUgFioPqqdKPR8di6AOjALJeuM52fIJdy4B7yTHoZ8rIcp4VgaUt
 sGYmGfFrRy3jaxIPOX62dyhIijW6cdrTxXK9cZ3EnuK5PrXd4RlRI+nsF03Vb+8ZO1Fc
 Owo3BSeRk5AgcEgQ3CpkdM+E3EuWqbKbD+UDt72ZTBBWjAml43EZxAH3s+TSgE+6CwKb
 hFC8V/8Qf695zgDbp189XN15uwgfZDabNlUz21wIQrKZJ+S/BYHOoX6PN4okmhkuVFAx
 St3Y2dcbtFkNfBXBrLMe9MAsC/JLgDtPjP/VEEwmiU/BoiFhmacmH034E8pvV9FNpZE+
 6I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164436; x=1796769236;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nz0+hiRzBcZIG0f/fg53AYPM3SURNEnyXM6uSmVqP44=;
 b=j1wYLy/oDC3/vaXifJx9XXenBLhAt7ZMYcpH00vY4VpereduQz4rg9+NYC5qvdKAL6
 dO5rsQEkBZuUfryq2W/Bd9VffCl1SQjko/Cpc8aF+iL5fw1sr3f7N+iEpnhLAGhHJOJ0
 6HpHcBaAP/Unwyg2KXZI3Dml6fRBcGlaEBcP3jjiN7pnOKQO2YovgFaIxi5hmIbhEPKk
 +dsKFHEW9kRdE0XY5fyFwl2Zkt5ZjkyD+ROAjLfMAsnKNxEWIy4shRhARcqvYf+41Fah
 mlMHeH+A1I45z4hJJf9MfiWREsXGzz3L8BqGrztc4aYnQ1Ce4OkleRdCPQjBYKx48UAm
 xdPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFybOAUiRbAyB/C8+w5d8Q70iVJvtKri2PEZrvOmAPUlLMVAhZgZCPLyKjLJMsVyV4agOnkKw8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/CkB/vSREGreAuUlBHc1N48ANVIOYTFcN65YFThhzhw04Hb5l6
 LzQnTTim7+Navr7hY3bDSmoR7bx/px87HpEixOHR7a6laA2KUSGZQ1k9
X-Gm-Gg: AZFdTZcjYEMjokjPzvFS1Sw2xbuGpRqRYEfUFreazyWwylWQ3HDibCsSjwxni1qSPVz
 ZmYSDUDkvfWxthj2iDIHAC0TXlj6CaMPKQhoaw2yes8rLcXxT+nznSsxvWaFp25lx4IQyRUwzVw
 gUEMIhbEI9YQBWglNH1OrDdJUA3bQdQHytoH3R8ehD9XKAYw6rnYqfvs9yxGbbGL80BxmjCrprF
 Ghm1AqSpXXT6qoimlB0ttzKxmWSUSIfIePAugmZrqQP90e56dFQwNizIHeSgNMyQOypN9wub3ao
 mOzBERrK7uykzyS41cFjvQbfdNapZwG6c6VIU0BmEMt3UGd/oHtZTEaESnIF5cQqqF1Ck1Qr13I
 F2JVUE8xpEIoHotxVv9uBRw/BCdEta1EFPZBtnL6j2szqaKnknfCzTBI6K8G/e1iYJQCtv492UQ
 IPmNlIwX5Leey2tVfp0PID0/EzDLyPK5Wqe1PVFApCBAAKlcus5gNY+CdAkignjweLyWVK+jGAp
 qMQL/Vz5wgGiZJDFVb08iFdi6/08OLTigsCugm6+wLWiZ8zRV/39lyLZsW8OP1zui2Fzv6VQOJ7
 /+CtNSSB8dzbHBw34kk3oYNM46qll8ayIeQjtejGsH2qPqsB8dPlTqXcvE6UL3PE2LFo8os6bh8
 kM4lbfxtUnWoh
X-Received: by 2002:a05:6512:4207:b0:5bf:ce41:b440 with SMTP id
 2adb3069b0e04-5c1bc7d6de5mr10853839e87.31.1796164435963; 
 Tue, 01 Dec 2026 14:33:55 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c344217ceasm3234563e87.44.2026.12.01.14.33.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:33:55 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Han Gao <gaohan@iscas.ac.cn>, Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>,
 Charles Perry <charles.perry@microchip.com>,
 u-boot@lists.u-boot-project.org, Indrek Kruusa <indrek.kruusa@gmail.com>
Subject: [PATCH v2 0/4] riscv: consolidate the T-Head C9xx cache operations
 and CSRs
Date: Wed,  2 Dec 2026 00:33:41 +0200
Message-ID: <20261201223345.475507-1-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series consolidates the T-Head C9xx cache operations and the
machine-mode CSRs those ports use, and implements the whole-cache
operations.  It is a prerequisite for the upcoming Allwinner D1/D1s
support.

The whole-cache operations have an earlier version in Samuel Holland's
d1-wip branch [1], reworked here for the in-tree ports.

CV1800B is covered by the same code: its U-Boot runs in S-mode, so only
the instruction-based operations apply there.

Build tested for th1520_lpi4a, including the SPL link, and for
milkv_duo.

[1] https://github.com/smaeul/u-boot/tree/d1-wip

Best regards,
Indrek

Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>

Changes in v2:
- split the cache operations by mechanism (Yao Zi)
- move the CSR definitions verbatim (Junhui Liu), except for a
  spelling fix in CSR_MHINT_TLB_BRAOD_DIS.
- name the L2 option SYS_CACHE_THEAD_CMO_L2, matching the parent
  option's form and making the dependency visible.
- Link to v1: https://patch.msgid.link/20261124195237.692679-1-indrek.kruusa@gmail.com

base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d

Indrek Kruusa (4):
  riscv: thead: move the C9xx CSR definitions to a common header
  riscv: thead: add the whole-cache and L2 operations
  riscv: lib: add a weak default for invalidate_dcache_all()
  riscv: thead: move the cache enable and disable operations to common
    code

 arch/riscv/Kconfig                 | 15 ++++++-
 arch/riscv/cpu/th1520/Kconfig      |  2 +
 arch/riscv/cpu/th1520/Makefile     |  1 -
 arch/riscv/cpu/th1520/cache.c      | 34 ----------------
 arch/riscv/cpu/th1520/spl.c        | 49 +----------------------
 arch/riscv/include/asm/thead_csr.h | 64 ++++++++++++++++++++++++++++++
 arch/riscv/lib/Makefile            |  1 +
 arch/riscv/lib/cache.c             |  4 ++
 arch/riscv/lib/thead_cache.c       | 56 ++++++++++++++++++++++++++
 arch/riscv/lib/thead_cmo.c         | 40 +++++++++++++++++++
 10 files changed, 183 insertions(+), 83 deletions(-)
 delete mode 100644 arch/riscv/cpu/th1520/cache.c
 create mode 100644 arch/riscv/include/asm/thead_csr.h
 create mode 100644 arch/riscv/lib/thead_cache.c

-- 
2.43.0

