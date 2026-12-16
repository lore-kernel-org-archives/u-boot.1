Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194F1606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=04eIe5dN;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ANWsvbUo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5F74410BA;
	Wed, 16 Dec 2026 16:00:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FxdcKhRD_zv8; Wed, 16 Dec 2026 16:00:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D6C140E00
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436830;
	b=lyWyzlVka4GXz8oDVJ5/RTII/lREjOBiEeGI4zDAOpgXNjJ3YFi+7DzH9DIlSv54rXqO
	 QbYc3wCO8KstEqPz3za3wEmc689B7HgFXLIeG6eTjJD20a9OIjaE+MPxWULPcyM34b9Nu
	 8WpSJvhFvtfl2aXnA/eKjhmf9N4JhJHj2PS+cT15LY/I/VcRTJFliWn/zBcPrz01KNQef
	 OMjFbpIYjDicwOgSDphGyb9g+jW6IcV6XP14fQrrIjVorXcuWQClBd1Kf+71aRKiddd5T
	 5NsfYUjDhuVSZEf+GwfbaeZQxr+2/WyyhzrZZHP1DhxDGMv+ULm9s/q+Cs7HZJJFIGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LyjaWAjWOUhAIC5agttzKolynJVyJxEey61PAy5S16o=;
	b=heLRYSE2/KLJ/Ok25SjnolD26SmpKGi1s8M3exQ+Eypdb15a+Nqc3uUo/ZriAv0uIE6C
	 ZRDmn8BKhkOhZmE/xAeCkXFBc6BqhWLrwPqEb1Oz5lcUW+wOxdw9rktxQ8Ck6YQi2Hgl8
	 f30SOq1iCy71XXFmuDRmmGSTmT2QfdZFmY3eaYGNuIN7uG+6Zs+DQr503iT99N2q4sUAw
	 3elD9KGz+3o3q2tTVXo689L44PIfHffONxjvbRfsgZfHb5c4tFPN+avFtFSWLzwNtAxAZ
	 RIKkuQKNSCR8fdEjaASC6PwHQghgG1b0O+PfR3KbKvEKms7NK/EmX45tiRLM6BSG0Uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ANWsvbUo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436830;
	bh=LyjaWAjWOUhAIC5agttzKolynJVyJxEey61PAy5S16o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=04eIe5dN8kr/ymmnB/HxesFSnpHtzuCmrnSb/5/H8GIqkHDPBMrNUvM7XKtv2zOsB
	 zb6xBZE1Z/KUKWH4d5e+u0fjcM+mEq2CK/IFnh/gpW8pR7BUeQuDAkD1AWaKCvS/1r
	 mosbTYxksPPURPApvpurC11n8N4Q0E9g1ZAppKph9X1e9vRcl2KYRCPLSuNLonpSSl
	 Z/CSceqCV11eccJFwsg0EuIkNyzIJg+JmLG5wk9gPLnJNyBAwYDaDGdM2lSRibBNob
	 jzqQ8C0PSBO7oEZqHMCsOLz0rDjBKuFNSgciN2JgjdrAeMnXb61cl/vfoGZpuYqIu3
	 8d9xi7KXzT6Tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D6C140E00;
	Wed, 16 Dec 2026 16:00:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C34B61BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A5DA940C26
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hk-YrNW20eLQ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 10CAB40BF7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ANWsvbUo
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 10CAB40BF7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-4d198f1a591so1720158b6e.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436820; x=1798041620;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LyjaWAjWOUhAIC5agttzKolynJVyJxEey61PAy5S16o=;
 b=ANWsvbUoHQ8U69EYXmNo0bVsPg5bIpkJUK9bBJkEjLnQf/qF4DLoCVApE2OFGF0F6K
 D3TOX0fERaKehXdltIWdawRZUcR9lJ3CA82ECmGYsUDqR3GmWa8HL+b7nTq3t9eFwP22
 op3vHw/0p7mLJmuUwwCrz07EHgs0/sCkiAqMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436820; x=1798041620;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LyjaWAjWOUhAIC5agttzKolynJVyJxEey61PAy5S16o=;
 b=nTDSorEEYQMkrl6JTy3NuKkIZkTPjROrIIObPzD/6/GE/i6BX1LxBrn+kiziTOyhkN
 pNKOlGPOtGR/LGVC82CcJGa+Llu3hSF90QHWiY3bHIyn6mvl08UQmh9Jt9Jv/4nSNbiz
 wPuLK7O6hninz7lMm8eUltN0iIWtwF+lEwuGSRtS8OeB+o4VH2E45XPC4PeXISzxPuB/
 NKFLGnHurBDpnw2RbU/SPbpj2bg75ntgpdvgHli4EJPVrFqe+T8Xqm0Dsi2cp4sk3Ewj
 1fnx9JRewlLTf+K/8Otr9agSfpDA4ODtxvE8yIfOppx7Six0v9e7iHcQXzVze/Q6EZp/
 7z7A==
X-Forwarded-Encrypted: i=1;
 AL+hErG5GImK8Z8iiJDEkmFjxehjR7fM3xwFna61Z8sHzmBX+4uXf3YrVJNuoKCW+wt9+D8kJgLuLNo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGdhxg4ZBOygBe7ivI3nF4zTzy6yrkgAaB8+aBIEwkBFvctzPEY
 /4gkFp/zojRG1jH6oTCZSzh/BUfWwflGdDFfEAZ241ZcCkmcBHlGR+I5reV6U1dFZkw=
X-Gm-Gg: AZFdTZcLikPMgGJyaNw+FHggDcoAn8GA09UUynMGgS22R4mUk/TPTmkWBQY9BQlexme
 1wMfLv5AzysTffVO2GLSmK5RY8WpJfEvNf2+LWIURUuRHZfia+4pqRL9oluWh23LRIJeN8qOAWs
 obpo2HIt0HUKghQo6I2s/dcb5kdlTn8tAOZheorLYDEZRn15OE1n1rPgagdysV5MgB+WBD1k0Y0
 q9r+nGizS/aKEsL/4X7xcf807gHptg2k4MkYz+hTia121ip6CCE6X4dDXJiRdfaZIBjUfpTQotO
 Lz+kqJlVELz5443xPJ052U/2XbsrIE/OgrADRYHo5MvVmBfBEKR8mzvCpiUt0r3psmUxw4h8W6V
 zPDMRuoGiTJyqO0ERVe7j+YRFLAVfKFloa8dRBi39AdBcr9qBn4fsXIdc6WXVlvmq0OdMPCTQ3R
 oWmwsarQNZHpillbfV++ME2G6zNEgB98OIKFgfg8khsKVrG8oZKYClKncp054cd0fSDpY369rLe
 hl2NTMwIcL4nZCZvyV3OwLc+6PuVhz7OwEZN7Ev5XI870qirYbYQDtQQseVP/dKw67j7HyaOMlJ
 I6xq51yVD1WqraCw2H1K2FA1XlVHUQ2gXdicAvCNYn2mn9EWIugxEbeIMWqatOnrKjBNVGyW3g9
 fXFAHyoMmIXRu6tZ7qCDWsC73tp/h4sUE9PcSy9MdTCDuVrf/f1Um+mVd1wHHiJEuk0t2TJeDhT
 20JGnBfL5VwAr+Q3VFBAewlDVPs816j7pMali2Pn7d2Ih9KV5k1bM=
X-Received: by 2002:a05:6808:6ec4:b0:576:1161:dedb with SMTP id
 5614622812f47-581f1f363c6mr3308549b6e.52.1797436819828; 
 Wed, 16 Dec 2026 08:00:19 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:19 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Michal Simek <michal.simek@amd.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Johan Jonker <jbx6244@gmail.com>, Padmarao Begari <padmarao.begari@amd.com>, 
 Bin Meng <bmeng.cn@gmail.com>, Tuomas Tynkkynen <tuomas.tynkkynen@iki.fi>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261204135913.444510-1-heinrich.schuchardt@canonical.com>
References: <20261204135913.444510-1-heinrich.schuchardt@canonical.com>
Subject: Re: [PATCH 1/1] mtd: SYS_FLASH_CFI_WIDTH_32BIT for QEMU ARM and RISC-V
Message-Id: <179743681895.849810.4912900863814611169.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:18 -0600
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

On Fri, 04 Dec 2026 14:59:13 +0100, Heinrich Schuchardt wrote:

> QEMU for ARM and RISC-V uses
> 
> * 32-bit bus width
> * Dual 16-bit chip layout
> 
> 

Applied to u-boot/next, thanks!

[1/1] mtd: SYS_FLASH_CFI_WIDTH_32BIT for QEMU ARM and RISC-V
      commit: 2407c1fa0b94cb1e3dd8355dea91fd00de01c828
-- 
Tom


