Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53C7606A6AF
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XvOhed5Z;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=ToFjSRiX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BE5760668;
	Tue,  8 Dec 2026 14:46:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 62LT5Myxg7Ig; Tue,  8 Dec 2026 14:46:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0D0D60698
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796741167;
	b=eAdQ7yjmxwmFqw5AdfCrGDeb4DLRapoRUvjb0SARJDYpdDcFe709I6135kPudrFBtmnU
	 8PBmxQuG+WgI3QqiDwYH2FyRDoX0MbVKpIB3rKYqg9cvNuMZE5z9I0leXKcl4VGoPGRvB
	 k/jXf+rmfSMV3KmrwGDJsOFlUzzJN5WjxBaz43zUNJbyUD7eCwkrSwRgoNIK/unw0iwvL
	 jbdJFOar16MrHdl+6zu5MKMD/H/xPXAZgaodAYnHkvKQZoSEdgPb8dGtlf0yY/lRWbKmA
	 01NY7T8LIWhLURUMJQ43IYAawJ+8YUEbhc952NSLi/Nq97nC5bSoS24a7RFP5VrBxMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796741167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vfLSFRba+dEi/NowgFQQnhjK1D2jB/nCRVoM0jHnFnc=;
	b=gHyoV19SopYuKdTtGk0gBvjFxKJiGmT1wlkyact31U11JvlikClryDXxBNjUpxLfdRJ8
	 5b2CoCRdlLqEzO1zRFqPOfVSQ3mDxjd4Cc9mwxKual3nUU5RoQwwhRmQ8HDQkw9nFU/q8
	 35Pcdho+MryqPyKz8qhyvFb4uK8m6sXHQUJEOkl0JUu7YH5kgcG5/IMLPrsJAinWiVmdy
	 rO2Jis3cpSopS7KGVijaTxjO5TiBmkpftBLOvEzbK1UbBo4qpfOVhSYFpp7LfmEpb9cxO
	 rMmPy8qgGTHmZjW3g1ZPhVqW+uJq1CZsut8bE429bvXT8GQhTgoz3oJATCiFAIcgDcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796741167;
	bh=vfLSFRba+dEi/NowgFQQnhjK1D2jB/nCRVoM0jHnFnc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XvOhed5Zh9Vf9mFFwed/DTQsOJuoVlfgNm/KfMb+nsQFlqv1XdwbQ7r3+V8bf1g3J
	 hIUyjNb5cKJ12iQQD+Tu5Eug2QycDdTS1muLjpY9VuUWeeZWox6YAS11j+iwdb5IvI
	 a2gQRzvPwyZzK7hq/hQFBrQFqAUNLOTmdXFbAocjiNM95OYq60fPGDKohj5mgrzVbG
	 CsGdQAgVb/IQbGvUiT+pdcoJFLuwOqixRegRJx+mG7FosiN1ZeFuBSy3Ic//vMAJc+
	 beBaE6V0A23c2jXT8FskcZgbqdt0P+hQzh/UcJ7NMrDr+1V1JEDqt5j4DE9YqzqjTm
	 JDyS2D7b19DGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0D0D60698;
	Tue,  8 Dec 2026 14:46:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 560CA317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:46:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B95A80F50
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:46:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ANnnh2dyopkn for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 14:46:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E302E80818
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b136; helo=mail-yx1-xb136.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=ToFjSRiX
Received: from mail-yx1-xb136.google.com (mail-yx1-xb136.google.com
 [IPv6:2607:f8b0:4864:20::b136])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E302E80818
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:46:03 +0000 (UTC)
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso4267481d50.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 06:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796741162; x=1797345962;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vfLSFRba+dEi/NowgFQQnhjK1D2jB/nCRVoM0jHnFnc=;
 b=ToFjSRiXTAdx0mx0JtB+0K9kuzNyIWljBEsufdaCbNyCj4alvyZErV7fgW6DOCTLIz
 0Mw4+CmAcHvzmD/AWHZkGIKebkacK4YG1HW+9Eg3Lx1Iyh+iCF9N1uqbkpRRzZ3JaAqa
 zHN0Kvz6nzbX4aKUAA8CzD79wL6oEzU3IQyCCV8n8du5H8dCke119qClbAsNiYXaGXcF
 bC8V6ZLg21F7PvRFo6KGZ4KESMmMBfd0PXobAjxie9iveTSxJxSLWW2JGFmpN60xIgle
 hF1VSKLuyXYfVChQEI/L8YKsy3SZV5o0VpWoGw90XiYxl3lIpukK7tCGAU1+uWWlvwlR
 1p2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741162; x=1797345962;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vfLSFRba+dEi/NowgFQQnhjK1D2jB/nCRVoM0jHnFnc=;
 b=H8pH0DfRGzVYQrbvmNqSR3+1RcW0xpd68bEhSs3XarZjZAUtILqwJmdTKIg1VloZWJ
 0F1GZ0WZPo0iW9FEqb2u3+meGwLrSabNrO3ZvHaAZG8Uc21L/Q+gQGFbRXZxhofvroGv
 7HR86pGWBbqbNxxI3KQPWK8iSsHGFE7X90jbIqeyHJZ9/hZDl8DRWsba3UZnuFAElTjK
 U5JG7MRp1A7+uz+9dPUReBMUpE3uLgKxo9nEc/vzjEdUWw+mQJZYfmJ6CL4YWRy5Wkuc
 COez/6ABrJW+xLL4KJZ7SkU3yGsaHU1+QFkjxk1TlS9z9Jr8YtRnicdZ3MIFoUg8CbXx
 rMuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE73jaZFxW5s0V36BVY4npqWrNSgZnyv1hI9S5vc+bYVdPNm47eoTzjJ3Qqv6VeOC45zJFuAWE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHi5cK1SpQynmadwRmKvhM3m/hJAmXDVSl9E0eY8NUyKbCx+Bjx
 YsalnYid7N5sAd7riY/tCRTjYr/9DD1qp/J3scGYHEkZgysre3rIF8MNJsHgYmGGA91AEo/lGT+
 wOSQ9T/CoRR9k0k+bk0JBLwfegC8/2RTFN3x6clL3ozNfqlxgoasbm9Y6ng==
X-Gm-Gg: AZFdTZfC43usN4vwaU5miZxJx36XdtmKNyCwxDzZiDG+p3/eDAOJf89HzX/P6mn8IjJ
 I9kg6sTVPXr3h3xVeMLOdZTvrucLfuhrVhqCwwLmhp/75dk7Lp7pEWJoBsOISeT92Lbjx+IYNRJ
 KQgaDgRDfoy0c/R6j8eVTRDiO6K1IKSlHQG48GDStCysKEZC9bNFjYqQNumyhu0/jfDLrM2yaDC
 KET8k4lI2DIyHy6RIiVVrHV/QPXTuwluEfgnvpuMJfxx3wyjVUggf4j+KjtKvR4V4xluub7Riy2
 fVWEpWlK7h6uBIjFtMTC/H9JO4KHAVHMnroq1/n0gKeOAt//44uBoRxj+uTiKox6hbSbRS6HsP4
 LzO0wEItTRtIpLevKawFv/cG0s78eQdw7CB3khsRh0PjoASexyc0CBQVbAQExDAAterhBvULbSs
 QUwP+ik4O7fEF7tw==
X-Received: by 2002:a05:690e:418d:b0:67d:c7c7:f909 with SMTP id
 956f58d0204a3-67f724285b4mr4825589d50.80.1796741162381; Tue, 08 Dec 2026
 06:46:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
 <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
 <CAEev2e8xUBzS8_9xCvz+AVXkQ8cGBUOWptddEgcMhQ8cHbfwnw@mail.gmail.com>
 <a238eba0-31aa-4fe3-aead-7aae70de0e18@freeshell.de> <axSIAmcUDCZXGkNU@pie>
In-Reply-To: <axSIAmcUDCZXGkNU@pie>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 8 Dec 2026 08:45:47 -0600
X-Gm-Features: Aa3M54o1ECqtuYA3op4kE5qF2z8mmJoF1RcDFstwc4KhIcqzD2OSLqpsa1oy7F0
Message-ID: <CAEev2e8Na3WKb0ELQjDgOL94NaX8TPwoWGC9dcVksWL-SZXZHg@mail.gmail.com>
Subject: Re: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in
 DT passed to next stage in S mode
To: Yao Zi <me@ziyao.cc>
Cc: E Shattow <e@freeshell.de>, u-boot@lists.u-boot-project.org, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yao,

On Sat, Dec 5, 2026 at 3:54=E2=80=AFPM Yao Zi <me@ziyao.cc> wrote:
>
> > I would like an explicit opt-in / opt-out strategy for the M-mode <=3D>
> > S-mode Fdt fix-up. A compile-time option is fine, here, and to make thi=
s
> > implicit for all RISC-V makes sense to me unless disabled explicitly
> > with "=3Dn".... something so it appears in the .config but that it is a
> > sensible default so we don't require an opt-in. Presumably this is only
> > applicable to RISC-V platform?
>
> It makes sense to have a configurable option, but it should probably be
> off by default. At the time of writing, we don't have a lot of RISC-V
> SoCs implementing IMSIC/APLIC. AFAIK all in-tree RISC-V platforms except
> SpacemiT K3 don't require this fixup, so disabling it by default would
> avoid increase their binary size while keeping the code change minimal.

This is required for K3, Atlantis and all future RVA23 SoCs, and I'm
hoping there will be many more of those. This should be enabled by
default.

Regards
Anirudh Srinivasan
