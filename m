Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7877606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LDg3yXEq;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=t8kO4NHS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76221820B7;
	Wed, 16 Dec 2026 14:38:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3WNfTP4ybmFw; Wed, 16 Dec 2026 14:38:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD039820B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797431921;
	b=Eadpq2lrJ4jI/DUvr2nrWhPT4E/1cbzQJhvZDAMEflkCNAYS/oLHyV4oE0dB1CC/8BZx
	 LYawBniXo4IZwiBSRLyigniRy1jchf3vzNjICHfHqO29tEO48Sb+t0QoURuOUgQUbx+Yc
	 n778+lefMpnTdOMT1RVszqcqNlWeEcpdJ7EvGntqTRvPAxpLkFlXQMZbhIbTU+BKDjRCx
	 ZHz2F+ubo/Lbu9o/GUhQk+EmP12F+m+NmAjhvB9rhCMfsKxOO9azNcXZ8MTdffdTmZXSQ
	 J3OEWzN+vv8MAdcwE9W8GyJCKEE5P3+FUzqH89XkxcdQCFuoZi0maNheO7Tz83dXPsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797431921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=EdwgYK2Vw5jzkX3n7KE25ADh1pLHQFIF4Qz/8Q48ChE=;
	b=lUERlEuJA8m2ySYw3tsawos6tHQOrArgnagfmvQWAht+Ej0xmQsPp0Lp+HKLCkv8Mgp5
	 1Zgakc3ttsiWOWesXU08hYJuFAvISo+uHh/Hx1AVydteY32akzCWuQ1YyL1hTJ2noZRhl
	 3/4S293LLcZlqoDUmfvfsfwkHaVYtgSlldS/1ms8gzLouFoWLrzq7Esnhe/HSm5Dc39+b
	 siecvfQGLJNuPWT+Dlgbf8vgjKGTTOtEgh7p938uE9mBiK3rYZpveEVUS/lATsGoY3fdp
	 dZlLDA31/346fqsayWiHsbkiDNTgWvQOR60kN1+nhiKi+AuZiM4wR1qFuas3JLG8w7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797431921;
	bh=EdwgYK2Vw5jzkX3n7KE25ADh1pLHQFIF4Qz/8Q48ChE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LDg3yXEqb21vZ6vf7yBUoc1yjrY4fBSBhQFeJeC1wma7cOYZekWaja9V9M3VfeJlH
	 1U4xon6rQUug51M00mttJDk+1qxT5o6vfzbuNuejuaxc1ef5Dk2B1GL+F+6m3KYY18
	 s94PbI0tC84BGye9cKKPTTFy6X5xs7EFJzkpeQYzLPtauTDOXhkSTCZCsuThauGk0G
	 ceYzcojioL3Yq51XkqbpVTsjO+lcbuPp1jo+bIc2VS6wWeTOTYwYG8F0w+qdtu0ii3
	 RS02iQavVSInzI3fHV7TpY7JtBSWeNCu/3Q4Nhno/Juoqc51b4qx424oReQ6k8sHN6
	 lkSlOnPaw+WWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD039820B9;
	Wed, 16 Dec 2026 14:38:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A0FE51A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:38:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9314160884
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:38:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BCPw8HFH03L8 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:38:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9D2B60809
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::6;
 helo=mail-oo2-x06.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=t8kO4NHS
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A9D2B60809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:38:39 +0000 (UTC)
Received: by mail-oo2-x06.google.com with SMTP id
 46e09a7af769-862990b7bbbso740832a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797431918; x=1798036718;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EdwgYK2Vw5jzkX3n7KE25ADh1pLHQFIF4Qz/8Q48ChE=;
 b=t8kO4NHSLvmNLhMB8zbHOfluivyniuAa4bKrnN8avC/PlA0WfANUCqtUDoBLXbReC6
 dBnWNEwfbtNLX71mETzQ3YSaemyaoH8ct3afO6glnj9WBW4nw0/Dv/HCjE8CKX7j0sHQ
 NfgTX/DMD7kUwBBh0Tj5F4odcCJC+bAWLIbrg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431918; x=1798036718;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EdwgYK2Vw5jzkX3n7KE25ADh1pLHQFIF4Qz/8Q48ChE=;
 b=e9OKPGFsTUenjd2k9Y3MdVWPIlOD7oCnlr6G3rPTEENk2gcZMoHknpYML8PYi0sNDz
 AfVh/kgWIcM3TdcSdVgUZIA8UTjJL2U9mhD+6oy7meZmRzzCerkFRQYYs3vPYLpRM/1O
 i4RGYHu2d9wnanhPHdJ75fUWEv9gprws43wWz7biyiuMt7d+pvvn/jgw8uwuOw0/qECl
 gdPNxQFOYDThU8n9mOdty71lHynH2lzWsSuz0x1vnpkZttLuQ5omC1MZRQESkchLoERY
 fi2kgOTtHJmPFKG6A8YEzE0tplvsKEComMS95Bbek3dWbNcDXB8YSvQY/qvKfFb/NdcF
 QARQ==
X-Gm-Message-State: AB4q+uHWCYx2DZtUn/Tp1BYZNVG5gTO0vgH9dp5admSGqSNC+X8rI7bw
 IhBG17nW4HYVJ4bhB3PlBxFMF8zLfpSMC/Sg76fzV4ryHRZ9PR1kaYXnOsDsostm1J4=
X-Gm-Gg: AZFdTZdY47uXlzH1yNN26jdmnfuGi4LZdb00qDK2cuoBxCN9Lk9oF3WiZFntyUzvZfj
 V/rQoL1cxwhnwtl9+o4Mzh1mJDrgKv7Q29lWLAInMtyeTxgW1R2ui0Zc8o7Y8i02ymU1aCd5lse
 kvO+VWc/vGSG0R7xxQLJagVnM/U87hMOhGb+KdqdFKK+wrJiaGEFBqs39pdY2WOtRxcdZNyeBf+
 B/O9j1fLICDBBDN9sMNn2XKDdUylIqRQm+P+K07hu4rBXvxUztYhvY5hfpFK4+YHAmZSdgd4fig
 6MIsybyBx423z5Ge1buGUxpDNBZBUEgHAwP82gWclYvTnId5Y2dyeqLkYcy1pS1xKgIUh0avQHq
 +mX2CnvvADYfFc+T1grxjWzvApgMELnbEFy6xHrQyYanlVQ/+os1lGkrBGaAdmdOkkLEh2Fd+gI
 gHh89KfQ2EsxseKwyZ9066OUDxp40x90G/Mb8SEL/rYWke+DohsS3n8YxARFqbdunTCaBfOqhbe
 X/Qhoua+BudCkIU8VmYOGsty4UCaBliaXJE5LD2R0CccZcsZ/kzovstCp9MVEx2ctp8m7DZdy6d
 bh0T1QWf7doK04YuGxvpyy/6DeI7vk5Glc50avT8aLl473ur6X2Jv00wnfYKCb8Q9tN/feI6dcQ
 6NYQuk3iArS56rHUi7scx/rDJCPFEQYYRJIRg/230W4pajF9mNVZSy2hhlSvzBJtyzoJnvFuWbB
 MibY58PvMUc8SF29QTRYB6pXAoAJzQvtfztXKdzmETXFAZP6eYg2/B
X-Received: by 2002:a4a:e915:0:b0:71b:7b42:845d with SMTP id
 006d021491bc7-71fedf8a063mr1835615eaf.28.1797431917933; 
 Wed, 16 Dec 2026 06:38:37 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa147cfdsm5129825eaf.2.2026.12.16.06.38.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:38:37 -0800 (PST)
Date: Wed, 16 Dec 2026 08:38:35 -0600
From: Tom Rini <trini@konsulko.com>
To: Stephan Lipp <Stephan@adalogics.com>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 David Korczynski <David@adalogics.com>,
 Adam Korczynski <Adam@adalogics.com>,
 Security-cvd <security-cvd@anthropic.com>,
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>,
 "glaroque@baylibre.com" <glaroque@baylibre.com>
Subject: Re: fastboot `oem partconf`/`oem bootbus` command injection via
 unsanitized parameter (ANT-2026-CB03SYXD)
Message-ID: <20261216143835.GT3263933@bill-the-cat>
References: <LNXP123MB2075EFBF7A95E39FFD159BD6B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="uYNW0fEjmpCXHkDG"
Content-Disposition: inline
In-Reply-To: <LNXP123MB2075EFBF7A95E39FFD159BD6B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--uYNW0fEjmpCXHkDG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 09:14:47AM +0000, Stephan Lipp wrote:

> Hello,
>=20
> I want to report a command-injection bug in `drivers/fastboot/fb_command.=
c`: the fastboot client's raw `oem partconf`/`oem bootbus` parameter is int=
erpolated into a console command string and executed, so a `;` in the param=
eter runs a second, attacker-chosen U-Boot command.

As feedback to all of your reports, this isn't very helpful. As your
reports note anyone can have Anthropic do this, so if we wanted that
done we certainly would have by now. If you would like to provide
something more useful, please see
https://docs.u-boot-project.org/en/latest/develop/sending_patches.html
and then for the issues you've found, work out a patch yourself, rather
than having an LLM do it. Thanks.

--=20
Tom

--uYNW0fEjmpCXHkDG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayKiYwAKCRAr4qD1Cr/k
CqKhAQDtkkYn2cuOor0YLVA5GLjuCcSRULGtNc5bRokGYfjDxAEAvqUWVk9GtQZp
RPyRJxSUQ+YgGAA9jXwMiK14yio4swY=
=VInM
-----END PGP SIGNATURE-----

--uYNW0fEjmpCXHkDG--
