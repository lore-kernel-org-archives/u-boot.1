Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EC6606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pUxYrB7V;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=MFKN8Cq/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 148BA40653;
	Tue,  8 Dec 2026 17:48:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TBfyPSh8EW5y; Tue,  8 Dec 2026 17:48:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E68C405C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752138;
	b=cwV8kS07uBZWZ0VFlfXmcCTAi7ncMY35i8/8GWgQdpWKE57ArfzKq7cZ7rZeLp4oaOHM
	 CKJvU55blPeLX6ZcfHvdjPnDC5Cyec8YYl1xUNHcfsmqbuo/BdvsK77QcrIhNOfrylB8V
	 iCamYOvuTMYlrL8xEcrdgEqFfISevkw4OF8bKwV0dSG9DPNuMHJ5dGyqY3AqNP0Cl+oks
	 ma+aTMlVEbwAUio+YsA7O+nA4lIEiIsAMASGgG7I1wEwN6/iZSqbb0Y6vaICllc1CGb6y
	 rHcetdO1N+Shevn0rN90hCijjWLRhawifL65rz+deq/gTUWpoiMS33Sd3AH6g0LR/Rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=O0FWrwNZsVd54P+/TlzinHYj0Qk97bjZ0Pm8EKadMpQ=;
	b=aXUfJ62O0osGMEmOsRS1urtuJr7bzbgwVJ0EQApsStavr+2dKXvcee52zP0xirzYW5nV
	 comIrLN0esDXoRY8ernwVoed2PtrjRPWoDH4v4HJY20YPNpsTIPRPdFXU2+ajQrGnb8+t
	 LAdsagdyFofgwb9lThJGxtRqR+aou6w8MULKrKWgz2fbIxk/mP5ssEsB7d9Hd6M67LBzI
	 pH9SCzGQgYQ9a805n2v2jKpW3rloGLvHLEVS2TF4sR3WqnQQOIigyaVq9eRnFGnxeUdwb
	 pEkI3gsD+Qp99QsPIt+lbl6lXVWwsmK6lZdNewW8kBGysCHoHvmQWy1wnavLqyiwk1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752138;
	bh=O0FWrwNZsVd54P+/TlzinHYj0Qk97bjZ0Pm8EKadMpQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pUxYrB7VS2inr4T8G44borxFDiwcVz6jwoqH4RpMa4krd/KNdwiKzdnf2NTufN4YD
	 KCTT36Y5dpYLuahGkZrEdhdiMO53wvnWPTFHuSxgGLoHsJtn3HDVfsyE7YZ91xG0I7
	 pdfkvPJIqMfOCtLSXFub5IR6yJjKA+I9Tjh0vwIZ7N+MYLkSL2CgGx8u0I4L0JD0N4
	 v3yp0ttGt75FBfv5xt0stiQD0LiGiT1UEu3pTTAQW3y3aUPLrrWkETtNU1OLmPiHMU
	 uXdnPViNI9/pRz+88JitRiTKfz0Suz3iqn5VyZA3qPIjeU7OC8tMNCv6tgG/fZEBPa
	 YGuzHeAYo4bPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E68C405C6;
	Tue,  8 Dec 2026 17:48:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE1382FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:48:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF185405E6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:48:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jG1QKYjObFSX for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:48:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0557A405DE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=MFKN8Cq/
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0557A405DE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:48:55 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=MFKN8Cq/PfUU7IxvswrCfhA6ZzuSkSU9ELPKSVOkkXbqrQS2SGJ3Zw+TGEy55ETcWP7qqUY2nCOEmAmsb6nBDbgnOAggbbxTQj5HyNLBsgvQIWaIN7MxKHKtCoCcqQ8tFnRrPXgF7XQDsH+uMrB9Pi37m77SWyJ7cg3beXCbSE0=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=O0FWrwNZsVd54P+/TlzinHYj0Qk97bjZ0Pm8EKadMpQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796751978097536.4892224243162;
 Tue, 8 Dec 2026 09:46:18 -0800 (PST)
Date: Tue, 8 Dec 2026 17:46:05 +0000
From: Yao Zi <me@ziyao.cc>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, Yao Zi <me@ziyao.cc>
Cc: E Shattow <e@freeshell.de>, u-boot@lists.u-boot-project.org,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in
 DT passed to next stage in S mode
Message-ID: <axhCXZ0-6J4C4Pq2@pie>
References: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
 <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
 <CAEev2e8xUBzS8_9xCvz+AVXkQ8cGBUOWptddEgcMhQ8cHbfwnw@mail.gmail.com>
 <a238eba0-31aa-4fe3-aead-7aae70de0e18@freeshell.de>
 <axSIAmcUDCZXGkNU@pie>
 <CAEev2e8Na3WKb0ELQjDgOL94NaX8TPwoWGC9dcVksWL-SZXZHg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEev2e8Na3WKb0ELQjDgOL94NaX8TPwoWGC9dcVksWL-SZXZHg@mail.gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.745.11
X-ZohoMailClient: External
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:45:47AM -0600, Anirudh Srinivasan wrote:
> Hi Yao,
> 
> On Sat, Dec 5, 2026 at 3:54 PM Yao Zi <me@ziyao.cc> wrote:
> >
> > > I would like an explicit opt-in / opt-out strategy for the M-mode <=>
> > > S-mode Fdt fix-up. A compile-time option is fine, here, and to make this
> > > implicit for all RISC-V makes sense to me unless disabled explicitly
> > > with "=n".... something so it appears in the .config but that it is a
> > > sensible default so we don't require an opt-in. Presumably this is only
> > > applicable to RISC-V platform?
> >
> > It makes sense to have a configurable option, but it should probably be
> > off by default. At the time of writing, we don't have a lot of RISC-V
> > SoCs implementing IMSIC/APLIC. AFAIK all in-tree RISC-V platforms except
> > SpacemiT K3 don't require this fixup, so disabling it by default would
> > avoid increase their binary size while keeping the code change minimal.
> 
> This is required for K3, Atlantis and all future RVA23 SoCs, and I'm
> hoping there will be many more of those. This should be enabled by
> default.

I don't think RVA23 requires Smaia/Ssaia in anyway.

For now, we have roughly ten RISC-V platforms in U-Boot tree, and only
K3 requires this fixup. Thus to me it makes sense to only enable it for
platforms requiring it to minimize the changes. We could make it enabled
by default in the future when it becomes popular in practice.

Let's stop bikeshedding here, the only change I'd insist to request is
to introduce a Kconfig option for this feature. The default value
depends on you, but please avoid increasing the binary sizes on other
platforms.

> Regards
> Anirudh Srinivasan

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
