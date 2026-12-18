Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88448606A332
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GTxb9hjr;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=icOLHUby
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 627DB410B4;
	Fri, 18 Dec 2026 16:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lA1yKWHCIjyI; Fri, 18 Dec 2026 16:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2DD640FC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611419;
	b=GZBUFusoM5k/z0h/EIYuMdAWblJXbX6yzrW5qFq9wdNhrqL2BhT/QxSQX7MoDuVHXHs3
	 8nNLYGwU1QI9P3g2TRkY2fLueNvHqQXp9zMuA6RFFkYvngH7aNp1TTs4ttXF1kGRO92zR
	 jTTQT40Xt2rKtUeOuOIe2T0ZRYMv856A28j4hl6qKHfoF9cLvFx26DkdfEn5BvEtE4nHg
	 xbSMzuaqODgBufXHchN1PiGQvQDH1JYuT0eVlQSRABhU0sGSsYeVdkCetMPtWEvDjCe/B
	 YB65NammfburFdXyOkD/pgBft86lWLj8yeRrjn/frxQso4ZWuS1bcxJo66VPEPVCF2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LP3ZtqIXERq3lFa8QgmjR6nwul8VNMxUZeBDBNEqzMo=;
	b=UTHOGiuN5dnHMymD71+pM7FNYb4GIjEf0Zfy3zGdGD3zUD+Yl13PuNvCFnbJS5FfDCiU
	 ZVJEDgk+4ltDFfPnPb4sehOY859cR+9Kx/yOcjWADJyNlEVv/oP8+Nxw/CA2DVGvZ5Ow0
	 h0ltfVK1KayHl7bYGoqggyaAktM8ndvZkoJBs4AcLTvUo5XU5pXS7rY4V6pu45JiOEsM0
	 Sk4HOn4J2JG1rPDfWkfzKjthqnXbwsB6wybtNz+YJmVOy3Q+krRqwYAQh/nv6XzVkM88C
	 cJld6wcWKs7eE07Pc58up6sub7EMVeEYLolmNc+AD82MKm5nOxsOD67dAFgrCggNUgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797611419;
	bh=LP3ZtqIXERq3lFa8QgmjR6nwul8VNMxUZeBDBNEqzMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GTxb9hjrIqf7WdYEJ3TR+HPxQD2U3MdsWUdLmzTlc0VeLdOmZn/9pIpE8tc/zlFXe
	 WNp1OPOTnXyTs0NQ6cZu87Ly6iWenyy0RRyQpsh4/QTe/Cz85ezck8o10ovVeRyPkI
	 K478moPBNsUybIde77wrFvlFKV64SZTE/MOqxFMb0DpwSr3/7tys770clTAmoYQfJO
	 iejpv5B4kJuA4g1ezD9R2KxO6uNxlUNHM88Q3/Tv0MFX1CZfiDTlf4730vSSPwPQRs
	 TcLvrydzTCTWY2IkcVTbtahcPxizlZ0qlGglzSuVS2Tkf8PqQixIUA47zMRIm4j2jj
	 WOXvpDYA26KmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2DD640FC4;
	Fri, 18 Dec 2026 16:30:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A3FB6D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:30:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 89CBB606F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:30:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PP-E_qBFmX1a for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:30:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C479D6068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=icOLHUby
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C479D6068F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:30:17 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-85a5455bd3cso1196178a34.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797611416; x=1798216216;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LP3ZtqIXERq3lFa8QgmjR6nwul8VNMxUZeBDBNEqzMo=;
 b=icOLHUby37OGRlX9NnCrqH/wWqlQXInmxFRPm/yMIcPqjXnzLjlDQfp+dMsl34snf4
 fsEWCk0t4Bc20Fu9XaYGmIZZSOvAczBCkz5JLC6CVRQ0xYAi4iE1AR4oxYjLtc7eRm2h
 PT/DtO5nPV5vb1BprEw/SGLQv4MNoi62g7vq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611416; x=1798216216;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LP3ZtqIXERq3lFa8QgmjR6nwul8VNMxUZeBDBNEqzMo=;
 b=jgqWI51iCGW7sDiG4c9Qeq2bc5/OoCqTL0AeRnRrdrGttcPmDisp/CEF9ZtKKrHm8O
 6C/lfwabGdt1kLEnOcFo0ItNKpvZ1p691z5/KzSh9ZbJXIf0kSOvV1xt91EHZMYE3UHx
 B2sTzetqtR+LX5DdUBZVLyRiaEwgUCCclQ+yBMsKrKyWDfitAoVlrUwM1qmEUtW+5sKF
 0CbCJqgjhvffCJ6B5Mklt6j2WrwGM29OqZoUNF/Unv4jqToicASucSHeJnDiwaSmxD9C
 7B71Gf5dRwZa5KrpwIKD4/rc40myZT1xIopi6ph8BYZU2lpw2r1cgACnSfcxecPeozNA
 88bw==
X-Forwarded-Encrypted: i=1;
 AL+hErE+LlmqGUmyUlEEYJ/zyrPc2OuD1Dg+eqUt9hTO05c4P+OKAScOXoIT8EQ6aOf4ne5g1B45lsI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH2oAnhZu5xiG+RjR7tC/NfJMECGDg4I+KDRIEGP5AxQzYuenrS
 73lMsmoyPVdX1Dv+YQHm41CIio12gRxwEkSlzA1o+DiMk+6gl/vXCMgbUsaWSfc2xjH1lDKCYkn
 orZBv30KkLW8z
X-Gm-Gg: AZFdTZcYYWCDXAfwTf+BGrgyOChER/R+F9wjBURcK/kKQ1VUyX7iYpeiMXAWjwK19KJ
 NMYpUAUlMbuPDz/+NImBEUnoGDZd6q/FrtagfIhe7oVEp6AbCSL3F7lFndh0YKWh05bDzhuoM20
 frZozX/Rve2rs5STq06HN/ZRItKgoumYmGgXmgwCSutoNQghXcu1/WRsb7c+wmlrhWTGVZN/4Pq
 3a/AZc6V7NSZs/f2KwFT/tGlBPAlQzMgH22DXkkDhXDaTeCdWOxYnqXAnNFDWixDeT40q7/PYTL
 ZBnAoINqvqFTtZxOcmuSuKePx/wm1vXp9dq74qM5x33xGlQb0EvJobIvfRmfrfAVZ/ZnBUTU1NJ
 WJtZg8sZzED5Br57q/neunXOItX2naujS2D7lObVaNxX7EhvHCr6k7aK2x6kg1YMuyWqxceHKSe
 UrFry+EJOx0DWT95PivYigquTs9iX/DP7A4w5KqnczuW1kImn0UyBbJGHkppfkAyptMLCpd7bkQ
 hJEKUUh3+UY1ULI+vfF3IeqF8l0Wgzc5NSKaCki46zUCU5UkP76iPqoF5fDxPIRDFwhNvuxmgs0
 fDYD9nIYst3ok+ineEhOcdPFlKZ0paPwj/6SxEBVI4ChvKy6r94xSLwam5yZPjMmcxdAFT55bFA
 jEvXHusc0SY6PCQNBWkQwsOOz+p96wUc7If/lDnmkcASbo/CpgPW2i3LaYWkp9IWAWGej77bjNg
 FCQpzQcCgARy70TglJOs6pytPpeIfX2gAnLmXRViURIYzfCeqiwSOb
X-Received: by 2002:a05:6820:1c86:b0:727:861b:a3b1 with SMTP id
 006d021491bc7-727861ba5c4mr3824207eaf.9.1797611416333; 
 Fri, 18 Dec 2026 08:30:16 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa271841sm11291033eaf.4.2026.12.18.08.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:30:15 -0800 (PST)
Date: Fri, 18 Dec 2026 10:30:13 -0600
From: Tom Rini <trini@konsulko.com>
To: Stefan Roese <stefan.roese@mailbox.org>
Cc: Teng Wu <gigadevice2025@gmail.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Message-ID: <20261218163013.GN3263933@bill-the-cat>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
 <20261215233528.GA604801@bill-the-cat>
 <179758720487.293179.11850013460620633377@gmail.com>
 <20261218102416.1525316-1-stefan.roese@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="N2a2DbhUvJVE1IU2"
Content-Disposition: inline
In-Reply-To: <20261218102416.1525316-1-stefan.roese@mailbox.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--N2a2DbhUvJVE1IU2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:24:14AM +0100, Stefan Roese wrote:
> Hi Teng, Hi Tom,
>=20
> On 12/18/26 10:46, Teng Wu wrote:
> > On Tue, Dec 15, 2026 at 05:35:28PM -0600, Tom Rini wrote:
> >> So this makes gardena-smart-gateway-mt7688 too large to link. Any
> >> ideas Stefan? Thanks.
> >
> > Could you let me know how you would like to proceed? Is the plan
> > to trim gardena-smart-gateway-mt7688_defconfig to free up some
> > headroom first, or would you prefer any adjustments on the patch
> > side?
>=20
> No changes needed on your side. The board was already down to 10
> bytes left on next, so any small addition would have triggered this.
>=20
> I've just sent a patch disabling SYS_LONGHELP and ISO_PARTITION for
> this board:
>=20
> "mips: gardena-smart-gateway-mt7688: Disable SYS_LONGHELP and
> ISO_PARTITION"
>=20
> This frees up ~17 KiB. With it applied first, your patch builds fine
> here (gcc 14.2, next).

Yes, thanks all. I'll pick up the gardena-smart-gateway-mt7688 patch,
then the ID patch soon.

--=20
Tom

--N2a2DbhUvJVE1IU2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayVfkQAKCRAr4qD1Cr/k
CmRBAQCIUzAtl1jtlZFsgwK+UULZb0eLiFHBDGTf6kfxCt9D6AD9F9MfKu4dCdra
EH05Dkqs0/wdksUB48pCDDoTKQ05gQA=
=9uWY
-----END PGP SIGNATURE-----

--N2a2DbhUvJVE1IU2--
