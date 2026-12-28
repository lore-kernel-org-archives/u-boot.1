Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1312606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 20:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1LypDIk7;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=uNqkOZk7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3640280ADA;
	Mon, 28 Dec 2026 20:11:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ci794flro5j; Mon, 28 Dec 2026 20:11:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4E70B80A86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798488687;
	b=Fc2proF+pr1Nd+jo2kLwSjbkwfuAblbOGgtu88H6YWfC0wgABMfgjmRW7/VBtpVLnFXE
	 QNRGX0V6YWOcU6ubjW8S3MqmGtaCBEofCT10fbmBes2fMQjQJ9p3Z0PTTanRMP2gJrZX3
	 b5tnNNfwv/vTGzmbYtRsaQqrWtbspUItk0EFdHNwufQTP6rTBQhDxd4takrnYK1FzZAeF
	 0wqrMo+Ii4g+RIAS47sSZDGKjk3h/dzDLKZ7wsLOcTHyFelkQWqDKmdgsTAjNAr5/fZQi
	 4QdNsCv9tz+huyZTfSsH+HIx5dguQ+PGbuV34K8t3pkX25xreu1paYepfo+sb25/5JQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798488687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=iWMtYvWBW/BLM0L0/gUn+SffmDiRWNv8+tsPM2shTNA=;
	b=OVWZUQLq3+xMcc9hZKM9d4alibVO2yVQoHILrG6svbu15h/p1QHL1NGdbYxX3tYhnCQh
	 FdsIl+e+9mL+LLi1p+6s4v/DkfdR21HxTdVNgQj0oFE0IsYIZSwypVWcAEXDkMzoSR5CA
	 8Ttc44S/rCRN+wH4Iy7/YpAaMrezYnQrp3VJK4M12nFC++h64kpCz1eUXZclUcelPF1n5
	 G2N4gBD1XIrEfRiiZcKcvSSDnmmu2lDCkxP6BGN97JC3sB7nep/afcEw+VCAY3M4lPCqd
	 pUdSffKAfe5+u6inyDoJJSsUvFGGczOYVtwqGkFmR2jctKpcrM6vsxhrzl7UE+Oyzdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798488687;
	bh=iWMtYvWBW/BLM0L0/gUn+SffmDiRWNv8+tsPM2shTNA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1LypDIk7UCDqTi26vz+A6jOFuKau1tVwTINUj1q5M1nERskMdIWArwEVj/+jNZg4W
	 iUZtOdUuh/DU95ODKBkRfcejk1rb7AHjDotzQTof84I7+7bygvxmJiKEGo8vXqOy+7
	 zK12NMOmcE7Q9KSY+0AXR65dOCy4SWmXkY2hax8DmVaz3+E5LSbFln+oafo4lc0bdY
	 1XmkwTxeyUcG+8fvbwanhHW+WW1hGqQaEKPQObW7c8TX0FJlOiGDBX/C4V5rT2AMjQ
	 cRQ0feUNU89TqJLvP0eavpMfv09gB7RWG1otglAZnHcKpWA0VDFrLqJjatnwTWaZ6D
	 oqyZrewgzcmtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E70B80A86;
	Mon, 28 Dec 2026 20:11:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C7A7A0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:11:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E1A84010B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:11:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DaG_XKgYj3vC for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 20:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 983F1400A2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=uNqkOZk7
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 983F1400A2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:11:24 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71d6627acb3so3310265eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 12:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798488683; x=1799093483;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iWMtYvWBW/BLM0L0/gUn+SffmDiRWNv8+tsPM2shTNA=;
 b=uNqkOZk7ARj0+X4WiE7yMdxCY8Y8WlJg+I6UFrTuYitbQ4jDmpv3yK/zNFyAGmOJhK
 5GU9++Os16+YE7hfBHwLFv1QUhhwQF4J478QTpPkcj4EOu6mkCjmrMrC0YL49zwyslxV
 EQIuv+GLrUXbNxfz16ViQ8wc1TU57YuadKHXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798488683; x=1799093483;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iWMtYvWBW/BLM0L0/gUn+SffmDiRWNv8+tsPM2shTNA=;
 b=0BYKzvufo6Dk1NbBGp8ah+MrX/EX8lgOqRAFKjUTs6HG+IgPdY93BuR3m/B95heho9
 co7y6Tm1K0l382pw1auEB1ya8NVZ7tHh60rvqxVs+xEH9NQJcWN3g1D/b3x0YYtBRNFF
 RNLweNblPhoVTv3A3KrXP8mwVYYw+XkqK8TrnSd4Nm8ZRsFaznvAHDmah2cN7t28MTyo
 cOsxEFRvpYBFxF5ciCFJDTGq4/TLytnZY+0Jxj8BvbC7tA4kD+h0FnxEh0SXfh/eoWPb
 delzSuz7V66fh2/NT+eANj70vYhOCIJf2t4el4A80sHneimH/yeieqfumCWNX3cjT4mw
 SQcQ==
X-Gm-Message-State: AB4q+uHSbSZTPtTrhevn9e6shbzhEmulE0LsFS+E8xYvVAUQ+hs5IwFT
 tWoQhtf/Qj8lzbZHanbU//OZu4Q1WXCa9qYpA0g/Jl71dM5QdAIgQQyXG4ADthofZw0=
X-Gm-Gg: AZFdTZdZRpaa4SldNJAgYiwfk/VMdghOrdzcMOE2ZhSNBEoQfXlNHDCNtPGKC2mW5dq
 iyaqhOtad2qnt1WvhSc9YNNK11m3tpoClbdFA6wFMQTCQtSh/X1gpv3PfIeJMJrIg5PGswna3Df
 5hnZOptCy4vA4kOM1QGjfI1VrVShEWKRsjp6ClvEeb76imyrl5QXBrQQo+oH6QCpPYuczH637om
 xxIlulPfVU4ZXpiEpsUMrYBCFFTxuu6bowKLUSYJXQMs+PYPBYdtHc/wa2N0T/Fd1HYM43beRRM
 6P9Siibe2H56HFq+Y5Gk78s4DVRLJ+wI8Zwd+FVwVNwxZOIxIbFSePt7vx50/Db252dq6iMd0kq
 KjDC6amIJmxn5DSb5SLaAx3CMUchfkE4MGw0C8n8EX0SqQk/+GGWklWMsJ6p85j5jb3z8wwL/MY
 Z+SGfVw17dxoBbRuFrEZ5Cxcmi95Fz3Psi+h7QZGBM35MUzZkqxeozrBYqmrVGLOMtcsuKS9G4H
 gdRIQUrvxbioZEpg5UaLZkNTqYqNVxHmEYoorLUSCGSpmPkYJqmYKucfwsuvGhBrdl88yM3HLlh
 o7CfW7fRkPZgat/MQbT4xxIDFEqHYSsiW6G8+nTTwNSgGJTXkpKtz20HezAvNiWdWHwWuFKyPrI
 8lST6rJpK70mfVs9u6WfFaYHqU4u+pGKhZqUYRFyV4ybcFeQ/2oLVjiV3PRtPfGAv3iNRSMtQsq
 y1cYCNRV3iM/eb15SeYsRX1kJ5FB3aJ056uUHnvQZF7tmeb3Z7WqMZig==
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id
 006d021491bc7-73ac7e903dcmr15617728eaf.74.1798488683122; 
 Mon, 28 Dec 2026 12:11:23 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5220f0d9bc2sm13447495fac.8.2026.12.28.12.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 12:11:22 -0800 (PST)
Date: Mon, 28 Dec 2026 14:11:20 -0600
From: Tom Rini <trini@konsulko.com>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: u-boot@lists.u-boot-project.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 sumit.garg@kernel.org, maintainers@aspeedtech.com
Subject: Re: [PATCH 2/3] dt-bindings: misc: document AST2600 BSRAM
Message-ID: <20261228201120.GA3699183@bill-the-cat>
References: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
 <20261213073432.118642-3-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="0m1gxSeXWGClUt/M"
Content-Disposition: inline
In-Reply-To: <20261213073432.118642-3-prasanth.padarthi10@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--0m1gxSeXWGClUt/M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 01:04:31PM +0530, Prasanth Kumar Padarthi wrote:

> Document the protection and board-assigned payload resources used by the =
AST2600 BSRAM driver.
>=20
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
>  .../Bindings/misc/aspeed,ast2600-bsram.yaml   | 44 +++++++++++++++++++
>  1 file changed, 44 insertions(+)
>  create mode 100644 dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml
>=20
> diff --git a/dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml b/dts/u=
pstream/Bindings/misc/aspeed,ast2600-bsram.yaml

This is not how upstream changes are brought in:
https://docs.u-boot-project.org/en/latest/develop/devicetree/control.html#r=
esyncing-with-devicetree-rebasing

And please make sure to use the current list address in v2, thanks.

--=20
Tom

--0m1gxSeXWGClUt/M
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazLCZAAKCRAr4qD1Cr/k
Cmq4AQCJoUt/xCFy/dpDotCaPsHcYVnGOEU29PBXU8Jn2iEOjwEApWDow1PeN9tm
tB+Fy9rhp7ekVGMI08QRs/ED67zutwY=
=i0Bu
-----END PGP SIGNATURE-----

--0m1gxSeXWGClUt/M--
