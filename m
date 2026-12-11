Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EF7606A339
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kx0SKUnE;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PMHlO0bH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB4CB810E3;
	Fri, 11 Dec 2026 03:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DooOiS8HdmAq; Fri, 11 Dec 2026 03:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3171881118
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961205;
	b=j5A91xjyyHcy1ZzCsW2n4uWewf0DoisunID8gy+gS0QB1BJQBW99xZzn2achjTzzYuqK
	 gW3NUCPDVn3Krck6iiqUZCeMfLKsjXi2b1F6/W+RKuzVtfQjDlb3mq6undq42I5Rj8005
	 7Wn8FBH3Tb8ROrkG+O9GE7S4UfGHzk2Ip3Ga+x/o9l2TU5j40RvLj2SzrZQhMSE2Fv7en
	 Jo7Lg5YfSjW7tybmoj0C42jw7z3ucFs/HqEJ7tSiW7m4sCrciFIx1UhC1sNxK5NpO1qoy
	 Uq7lRaX/Lz0Sf0FYTxO9YdSVYWww86IRcQ19iqtTyG3h73FeeoU5QhTBM1OchjcpKpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961205;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=u1UpmOiJ4/cQfX2U95aLprlOdogc3t66f91U94CRq8M=;
	b=lzccB/mRmMq0qr0R4sPNA/H2jPQrdQmawZKXVexS+NtjaZYyBNQzenK4/jyUrmnJl4fM
	 9BgjtbcDd3J+xbCajALECuhD87u0BsN97Jk+hu4TsBhqylwR2fYlmrRcaL/vSM+P2oTG8
	 3P81WZvOuYpF22QJ6bdE/AjXyQ2kFZfC6Sg9363wA2pXP1wtERX0Cl0Apeuxi6c41HOqr
	 VR6HC6GaTa+BMtcsBxH7ikwInmEgzZbDIdCietQGO2HRb7ig1mTAHU4eF148HDiwJGeBI
	 nXuX9GgyplEumPlzZjoNFe9Y4lJyKyW2iqCqm7lR3AhW3Ezo30zSXtdqU8m+r6o3WFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961205;
	bh=u1UpmOiJ4/cQfX2U95aLprlOdogc3t66f91U94CRq8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kx0SKUnErWaXiY1bnuptb8lt7hJg8+87xrT/5GJDEp8rXNM+hgdrkI3r4Y7CuQmY5
	 F1WIBYzWHXnUqkrKohI6H+pKAJ/gFEQX9znpJDsn1HkZht96lnv9jdyBJMYjONorfd
	 Ocnkl5ulNaY+NCKOL1mSfFCATMk49QMWdUJn+jdlrfe9bUzqcMEVGWW85Zg7288wSh
	 NDUJ+h+VuaVjlgqC8ibkXC1s7wkFbYCfEYUo98u/TVC01tmbLojIKjMgTa2fESnsMS
	 BVu9xUqV+wXEKuAhqio7CcbKADzKBIiBF6Fgb+iNAGsO1F30hs5fJXnWOhNKKKo5Ri
	 aKNnC81BMfMHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3171881118;
	Fri, 11 Dec 2026 03:53:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1730A426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F1DC940742
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8pxqz8x_FqV6 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3718C4069C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=PMHlO0bH
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3718C4069C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so544925c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961196; x=1797565996;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u1UpmOiJ4/cQfX2U95aLprlOdogc3t66f91U94CRq8M=;
 b=PMHlO0bHdnqkEFj95X/Fi2LaL4nApacPVJSRoM4VtMTrPwgByUSLY4Oft2+32QDIsZ
 tbLTEx5iJKKp7qg+wfKP07j6rjSvSkYOlCSm+U0dF1nDDX55bfhhQeRhNRGiDdssaEdf
 B1CJHCXBHnVyI9//MJGn+vsjYRZUcw0yIJy9moVdrCK92q67V5SS96svtnXtdF6X27Z8
 G1D/kuQWZAfLYXE10v+fWTsuFV8nfZcp45yYuOgprTK0h9IJban+VS+XwRo6AtJtLz1H
 DXsXhOCdKcpJaGe2TmHdh0oLKG6qVZeKLB5dLMM0bD8p01d2GaAXzCKes8abg/eKiSAS
 0fLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961196; x=1797565996;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u1UpmOiJ4/cQfX2U95aLprlOdogc3t66f91U94CRq8M=;
 b=qRbM7S0WPHcm5tgB/1yELQ7NIzMAaoYHe2pI0RkRSm6SctFwnPrQAquYV4U6wclonh
 IYmTRn7zv/ZUsQIUMbsxHA/nk8fGP1YcekG9CilIc3aO6HAn0/r4d5hCaO9xJ9JiJc/i
 YSkV/NnBshI390oYrP4rG1BqBRay/ZlH/psx8i8zqjQWPXDwVzxR9b5Snsh9n0Wy+DK4
 HqkBfwZV+fkF9Sgmt2XwgxoBldlzOKQL4w9zd4tQxTApxqL2ycW4BXef9n/ffWVylBUs
 HQgrnJVCutXcr7IwVLmDMFNDCn+lUUESfHRmjBuKkzEIo7meXb0ONgncXyYzkO4UKyUc
 K35Q==
X-Gm-Message-State: APuU4Z+ehopeEUD1BJNd294EW06WjAOaGPNw7vczAcMzGAvK/oLmI1FO
 dfsCUzXn4kQmB5uJtvD0L72ESzwsKd2BBHvOP4QOvMc+/Ge2WSoWfbI+d0gCAoXm6iAifJIZKoq
 lalvBZAOOPVkmVmx2bu6a2sahlixXcOPrXsRvltQZ+M6t308cdvwhHtXwBGrXkT2vP2PtjqpmZG
 grqUM5lJcIsCy6w4kJqGTQKhRAe7iVXDrkW8eDF0iBAqNyKTVFfZmPVJlw
X-Gm-Gg: AZFdTZeFvC6NUWjWKU+gmsgf5+5JwHDveFZ61AmD8WUJvd4NpkfLdfm6wJ/fqSaPXNz
 oFNzAVtTVIXMiV3EtKwS/xKYXBGAAVek4/1SNXEcrYVeToqx4wJ1VufDsDO77GSVm/Lz6KzZiUf
 hFdIkfwnsak10twc0cHCothdG/VV9nKsRxEidv3Ied2XcnASfHQoTda7M7shpx3DuMs0iKQgAOY
 CKhHrOye73d5TYMvcuc/EDJSGD6uXdkV+TIiBOaJ2UhoyBPVMJy0P8bYtjfHfXOoN4apL0YC/WG
 kJxWQ1NwsrkHxyL8xBe8HZr2CKGkIlgvwTSRS/b/P752iQGqlBJ4EjHMefyf9lo+yLs/nZJPnLt
 6h/rPrRyMKuNJdw59hRVDkxOBsEf0SJ85RLq+k1Dd4almZITALC6+muicSh6v0XSsyXOTgMqgdw
 AYMQvR+/lrMH3Ad4NBIYV6tzLLZUJmBlvqx7GMCn/ya6uLXkFep/co+rPppjaewSWed6uc6hVO8
 dmUPyM6jrmfGL90r1aTns1OqfqbqMP/DYnpfpQCDAKWrK8M7jGBQ/gdaJtEIn5H1xFyEyizUBUz
 fnp+4HZ19FR6ISZPbhYW8OYDfmEhHWi4iRRY52i36QvJrA==
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id
 a92af1059eb24-1b614dcc041mr1382193c88.15.1796961195534; 
 Thu, 10 Dec 2026 19:53:15 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:15 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org,
	Zhouqi Jiang <luojia@rustsbi.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>, trini@konsulko.com,
 tim609@andestech.com, me@ziyao.cc, sjg@chromium.org,
 alpernebiyasak@gmail.com, jiangzhouqi2025@iscas.ac.cn, plucky@rustsbi.com,
 Chao Liu <chao.liu@processmission.com>,
 Daniel Maslowski <info@orangecms.org>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/2] riscv: Document RustSBI firmware support
Date: Thu, 10 Dec 2026 19:52:54 -0800
Message-ID: <179696098145.1299324.11120592736778236991.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <AEF561F2E6C94301+179509169842.3130233.16129671820912856303@rustsbi.com>
References: <AEF561F2E6C94301+179509169842.3130233.16129671820912856303@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 19 Nov 2026 20:35:28 +0800, Zhouqi Jiang wrote:
> U-Boot SPL can start RustSBI dynamic firmware through the existing
> FW_DYNAMIC handoff. Document how to pass the binary with OPENSBI=,
> alongside an independent update to the SBI_V02 help text.
> 
> Thanks to Tom Rini, Yao Zi, and E Shattow for the feedback on the
> earlier versions.
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/2] riscv: Describe SBI_V02 in terms of the SBI version
      commit: 12775b4604d30bc40f21cd8630a2e457e92ac6b7
[2/2] doc: riscv: Document SBI firmware inputs
      commit: 2b71a01794c53f10c646e5b313fee6eb7bca140c

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
