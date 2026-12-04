Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB268606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q+cUTlY3;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QbS0sawQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FCB4616FA;
	Fri,  4 Dec 2026 14:25:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TXnwyQiq1Ucv; Fri,  4 Dec 2026 14:25:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E302F61BB6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394343;
	b=oM3mKmJleQUQdCEC3SWgfG20ydOCF3MouC1Ng6FIpcYibj0Sz0rsgKpopDhvDbOL/gRm
	 OJNqgSVtE/UvqgIYUaKbGbmCv85PpndR1A0RD0U1H9TqZwapgMuCRhR5cLJuowXPwvuK3
	 mYZZO6qoeDraVOIVrJey28oaiq/XFqcJeEeayBsOt+5rt5OmWcxxXmFDSSiZad/I9cd8a
	 IqAAUi9EdUj2NfVWwoISqhZKoZebtDIIwIg6KRt+tRWi8THXnkk45grFItIfgekVRuH7s
	 ayfvm6i3ATzAOhmPkwyqpd+Ad+gMsKqfcQISyKRL4gslekic0DF3ycU5mldKEX04X0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QZJMRdb4RY1VnXGlcn4UMwFAFFt6R0vdxB/xvB9ztz8=;
	b=CmgqajoOAzPZ+rHyBCNPKPcfetluuCKk/nSmgHQK0fEda5aviM6Kux+UPZzCXxEQZRg9
	 2vMFSWFsSA3KwAMR+xs8eljKfJlZQTp/8T3xiekKUU5Rq68f/mekg3jkOdoRLC4jJZjmQ
	 bBtavWLG4tbz09mMbdTjs4idCeaoseOLxbThSbkeV5JPB0ehnj8XNnIFy/tgJheytEICG
	 bzv68BKvjmNWReOQdGDxsSn9W2Y3YUDWdWfagUlHtUQp7dHwEtc/pJZzn2O0lcPDkKgn3
	 IUIKDpsdMBnTDR3d6OoKlgV4EilthItXxHic1QV7zpOsGlpXjS/bLDeeg3MrrpfMjaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QbS0sawQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394343;
	bh=QZJMRdb4RY1VnXGlcn4UMwFAFFt6R0vdxB/xvB9ztz8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q+cUTlY31hxgp35xw9aB0G/SBZglXhC9YiV2o3y/WMtAz3cspr5tzf/D+vgq8WObx
	 L52b/Ip8+vHgMgqimQW0b3Ii/ZU+8UJv4hPpWKysyLO46yqK3h1uBv6hOmmdCPXwhh
	 EhLIRDMe9cCyzRrNWeF86oFjCDXTckp1rnk3s+Fi3ROPQV0uJenNoZyFTxfIdykdSV
	 1N5H6zYrosXxaDbIHDv+dqFPucPnoOvV9Uc830GVrJ4b9WASEWt4fYhE3nlfId9AEh
	 jXEZcuFm2u/TpXM7pTV5366tgIsUVkiQ2Hv3ixiTQY9Wzi2vJm5nvFQGRx8NBp/7PY
	 78ihRvQXqMUJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E302F61BB6;
	Fri,  4 Dec 2026 14:25:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F80F120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:25:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4547261B32
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:25:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPKdGAuKDcTL for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:25:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 26BC2616FA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=QbS0sawQ
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 26BC2616FA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:25:39 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4d5e645d1so4998267b3.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796394338; x=1796999138;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QZJMRdb4RY1VnXGlcn4UMwFAFFt6R0vdxB/xvB9ztz8=;
 b=QbS0sawQE4yd7XnC3X8ah64MpVS/GJpwyhhGngFAKl5NmrO01SfRXNdsP60kajn3Wm
 f4+P4/v6R+diR150aObmHNyte87z4gaVv2VeV+nQJsJDJHF7D6iNaO1xpYKrigSb+ez1
 UdplKRoaAwPHcbHrMh1g9Slt+FZSJ2YaU8zQvxbD1E3Dm4gfNr885a8UjIM2yo2oxhQ/
 ecVTr3IEO6yU5muxo7yaSon7+WLcP4/zC8jcr9PmwXJpR2s7JcWYITlhQ8VtxGmAQ1Ll
 0x8z8jq8DEgSNSPXZarz40aP0RFjc14tOPTqk+xFk1o9Oynv+QSCXs9KHYPzJbyHoWaD
 NsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394338; x=1796999138;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZJMRdb4RY1VnXGlcn4UMwFAFFt6R0vdxB/xvB9ztz8=;
 b=O4FxCAesCD2dpGzbhXV7y1a/ajloeHqi/eSvX5PawJIowFncwvKBNKqR3dJnC9+Bmx
 DercXF9E9nrUNs8yHzEycoHXnAHCd/vUymeIX7hHvQKOElvVjLLwlF2sNEzwTa9G8mWW
 SdxCydfBPgKO662Bq5k0fxWYHWBevRDUpNCSZ4lNPzLnXHYSjDLzrM1R0ZswnOhRsZz9
 bmAZemTX/swprVb+KtMW6hUa6EJ0XY2lwyGW4jrslH1RRhJ5iPT+jUekK2bhlBRRzC+b
 zd8djQ/CJXeAt6iMzG1T0C2wug98NDfqCskyjYsYt8lBtgsU358T25w9EIWCyJGvhWuE
 Xf3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEGMbE4pyGvZU6dLVawRvUWYccaXvbITKT4QPQmKP/z3NZARiwkemdWI3sMH4zYruVLpEvFmRo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFZEilpEfO3r0HOQ0LqkltjUzSpsB0QdkwJzVHpa7iu43CI7YIm
 Zn9EADAzwRaaQobU8XGA3vU9quvBIgrH8K/xNDMOdNhGvQdIuJbOyYUU+r46M4a5puHgYufpP46
 4pJOM33l9W7v1QjNGeuYMo8H3F0vo9YhwaDnNSbHaAg==
X-Gm-Gg: AZFdTZevXEvefG9AtT6zQNMMSC8p2i4/qB2OE2htgOVm279/27hJQuYNrmoe0zaJLRg
 gX8m9puQH+JicCVz6apXgyNbakwre4yfmfpcrRSJqaERMj7DfXIi6MVfGvBzXQ4DNw2Cgqc80iR
 gnadLdZpr4Ch+F/BtFEj235UH04a5hdbiMsGqezSWArHUcE5QjnhnxlvPDQCro/d0RXXHPzxivz
 pd1cEAR7E6jidJuMVsXtHeGBv6kU9GVDQAaCe2OhmztbPZggvQnwLZaWnkoYQ4UwCe12sPfENDc
 78tyDhTyK4cVp8aKaMr1y5zhUhbA1oin97a8c73Q2d8gPkb9Ri2b8bK9PAU2WHBZSIkyAgQlpXT
 sjDFFGsuhlW15WDcF/h/7J+L1u+AFg3cETkLoq0eiotv58Htzd8LYRYf9QkoTlyAjfPIYG/uQ/6
 CHinhNQEKfwtV37kkqMyFyzTGeXEs=
X-Received: by 2002:a05:690e:43d3:b0:67c:8ea:be19 with SMTP id
 956f58d0204a3-67f724b8954mr463128d50.104.1796394338075; Fri, 04 Dec 2026
 06:25:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
 <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
In-Reply-To: <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Fri, 4 Dec 2026 08:25:27 -0600
X-Gm-Features: Aa3M54r4BPovMTuF8zajO-2z5bPMpgXACciewxsZ-rj3QxcMHUN6b9R5g234l_E
Message-ID: <CAEev2e8xUBzS8_9xCvz+AVXkQ8cGBUOWptddEgcMhQ8cHbfwnw@mail.gmail.com>
Subject: Re: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in
 DT passed to next stage in S mode
To: E Shattow <e@freeshell.de>
Cc: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org, 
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

Hi E,

On Fri, Dec 4, 2026 at 5:10=E2=80=AFAM E Shattow <e@freeshell.de> wrote:
>
> Hi Anirudh,
>
> On 12/3/26 08:56, Anirudh Srinivasan wrote:
> > When U-Boot is running in S mode, the DT passed to the next S mode stag=
e
> > can either be the bundled in DT U-Boot and the previous M mode stage
> > use, or be loaded by U-Boot from some boot media. In the former case,
> > the M mode stage can fix up the DT to disable the M-IMSIC and M-APLIC
> > nodes on an AIA system (for example, OpenSBI does this fixup). These
> > controllers are to be managed by M-mode software, so this is done to
> > prevent S mode software from trying to probe them.
> >
>
> The way it reads now (in my point of view) is as:
>
> "M-IMSIC and M-APLIC controllers are to be managed by M-mode software,
> and so enforce any M-mode M-IMSIC and M-APLIC nodes are effectively
> status 'reserved' in S-mode U-Boot with a fixup to the received control

This is what OpenSBI does.

> Fdt from preceding M-Mode software (e.g. OpenSBI). Enforce again this
> same fixup when entering the next S-mode kernel to prevent S-mode
> software from trying to probe them.

We're doing this again here cause we may possibly not use the DT
passed by OpenSBI and use a fresh DT from boot media.

Regards
Anirudh srinivasan
